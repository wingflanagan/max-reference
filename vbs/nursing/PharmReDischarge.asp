<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
	<%  'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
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
					Dim conn_mind
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim MRN
					Dim sql
					Dim Result
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim LabFirstDate
					Dim adVarChar
					Dim adDate
                    Dim MindRS
	                Dim jDate
	                Dim iDate
	                Dim PreviousValue
	                Dim objRSedu
	                Dim LabLastDate
	                Dim iloop
	                dim InductionDate
	                Dim immunoName
	                Dim note
	                Dim patno
	                Dim UserRS
	                Dim UserRS1
	                Dim LabTable
	                Dim FullAccess

	                   Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
			        Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                    FullAccess= UserRS("FullAccess")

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

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">



					<p>
					<%



					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

				<%
				 Set objRSedu = Server.CreateObject("ADODB.Recordset")
				objRSedu.Open "Select EducationDate, Program, EduAuthenticatedDate, EduAuthenticatedBy From PharmEducation Where EduID="&Request.QueryString("EduID")&" " , oConn, 1, 3

	'Labs to insert in Note

	                    LabTable=""

					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    LabFirstDate = DateAdd("d",-1,objRSEdu("EducationDate"))
					    LabLastDate = DateAdd("d",1,objRSedu("EducationDate"))
					    adVarChar = 200
					    adInteger = 3
					    adDate = 7
					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Fields.Append "PatientID", adInteger, 20
					    objRS1.Fields.Append "LabValue", adVarChar, 2000
					    objRS1.Fields.Append "LabNum", adinteger, 15
					    objRS1.Fields.Append "LabDate", adDate, 50
					    objRS1.Fields.Append "LabFlag", adVarChar, 20
					    objRS1.Open

					    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

					    ' get mind labs
					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.abn_flag,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND m.mcode in ('NA','K','CL','CO2','CA','P','MG','CRE','BUN','GLU','WBC','HB','HCT','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','BILD','VITDT','RVITDO','FER','TRSF','FE','TIBCD','TRSATD','SIROL','CSA','CSPR','TACRO','FK506','MPA')" & _
		       		" AND b.collect_dttm between '" & LabFirstDate & "' and '" & LabLastDate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"

                	    Set MindRS = conn_mind.Execute(sql)

					    ' loop through MindRS adding each record to objRS1
					  Do While Not MindRS.EOF
					   result = ""
					   If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2)) & " " & MindRS("abn_flag")
					     If Len(MindRS("result_txt")) > 0 Then
					       result = result & "<br>" & MindRS("result_txt")
					     End If
					   ElseIf Len(MindRS("result_txt")) > 0 Then
					     result = MindRS("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)
					     End If
					   End If
					   If Len(result) > 0 Then
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 1
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 2
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update

						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabNum") = 3
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabNum") = 4
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 10
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 12
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 11
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 7
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 6
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 5
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 15
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 16
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 94
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 18
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 19
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROINR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 20
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PTTPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 21
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 22
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 160
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 23
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 24
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALK" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 25
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GGT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 26
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 30
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 27
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 75
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 107
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 54
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSF" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 51
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 50
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TIBCD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 52
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 53
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 37
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 38
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSPR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 38
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 40
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					   End If
					   MindRS.MoveNext
					  Loop
					  MindRS.Close
					  Set MindRS = Nothing


					objRS1.Sort = "LabDate desc, LabNum Asc"

					If not objRS1.EOF  then
				        objRS1.MoveFirst
				        jDate = 0
				        iDate = objRS1("LabDate")
				        LabTable = LabTable &"<Table border=1 cellpadding=0 cellspacing=0 >"
						LabTable = LabTable &"<tr>"
						LabTable = LabTable &"<td width=5% bgcolor=#dbdbdb><font size=-2>Date</font></td>"
							Do While not objRS1.EOF
                                If not iDate = jDate then
								LabTable = LabTable &"<td  align=center><font size=-2>"&objRS1("LabDate")&"</font></td>"
								End If
								iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop
						LabTable = LabTable &"</tr>"
						LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td colspan=2 align=left >Chemistry</td>"
							LabTable = LabTable &"<td>&nbsp;</td>"
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Na</font></td>"
                            objRS1.MoveFirst
							jDate = 0
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if objRS1("LabNum")=1 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Else
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							objRS1.MoveNext
							Loop
						LabTable = LabTable &"</tr>"

						LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>K+</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 2
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<2 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=2 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>2 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=2 and previousValue<>2 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>2 and previousValue<2 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Cl</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 3
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<3 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=3 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>3 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=3 and previousValue<>3 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>3 and previousValue<3 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                         LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>CO2</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 4
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<4 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=4 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>4 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=4 and previousValue<>4 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>4 and previousValue<4 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>GLUC</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 5
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<5 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=5 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>5 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=5 and previousValue<>5 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>5 and previousValue<5 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Cr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 7
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<7 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=7 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>7 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=7 and previousValue<>7 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>7 and previousValue<7 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>BUN</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 6
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<6 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=6 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>6 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=6 and previousValue<>6 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>6 and previousValue<6 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Ca</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 10
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<10 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=10 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>10 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=10 and previousValue<>10 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>10 and previousValue<10 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>P</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 11
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<11 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=11 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>11 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=11 and previousValue<>11 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>11 and previousValue<11 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Mg</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 12
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<12 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=12 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>12 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=12 and previousValue<>12 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>12 and previousValue<12 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td colspan=2 align=left>Hematology</td>"
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>WBC</font>&nbsp;</td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 15
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<15 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=15 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>15 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=15 and previousValue<>15 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>15 and previousValue<15 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>PLT</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 18
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<18 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=18 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>18 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=18 and previousValue<>18 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>18 and previousValue<18 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Hct</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 16
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<16 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=16 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>16 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=16 and previousValue<>16 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>16 and previousValue<16 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Hb</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 94
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<94 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=94 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>94 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=94 and previousValue<>94 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>94 and previousValue<94 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"
                         LabTable = LabTable &"<tr>"
							 LabTable = LabTable &"<td align=left>Coagulation</td>"
						 LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>PT</font>&nbsp;</td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 19
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<19 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=19 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>19 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=19 and previousValue<>19 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>19 and previousValue<19 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>INR</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 20
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<20 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=20 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>20 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=20 and previousValue<>20 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>20 and previousValue<20 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>PTT</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 21
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<21 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=21 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>21 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=21 and previousValue<>21 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>21 and previousValue<21 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td colspan=2 align=left>Liver Function</td>"
						LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>BILI</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 22
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<22 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=22 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>22 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=22 and previousValue<>22 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>22 and previousValue<22 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>DBILI</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 160
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<160 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=160 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>160 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=160 and previousValue<>160 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>160 and previousValue<160 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>AST</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 23
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<23 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=23 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>23 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=23 and previousValue<>23 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>23 and previousValue<23 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"


                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>ALT</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 24
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<24 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=24 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>24 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=24 and previousValue<>24 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>24 and previousValue<24 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>ALK</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 25
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<25 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=25 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>25 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=25 and previousValue<>25 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>25 and previousValue<25 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>GGT</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 26
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<26 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=26 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>26 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=26 and previousValue<>26 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>26 and previousValue<26 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Serum Pr</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 30
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<30 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=30 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>30 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=30 and previousValue<>30 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>30 and previousValue<30 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>ALB</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 27
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<27 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=27 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>27 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=27 and previousValue<>27 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>27 and previousValue<27 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td colspan=2 align=left>Other Labs</td>"
						LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>VitD(25)Hydroxy</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 75
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<75 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=75 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>75 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=75 and previousValue<>75 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>75 and previousValue<75 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Vit D(Dihyd)</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 107
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<107 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=107 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>107 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=107 and previousValue<>107 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>107 and previousValue<107 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Ferritin</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 54
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<54 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=54 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>54 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=54 and previousValue<>54 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>54 and previousValue<54 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Transferrin</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 51
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<51 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=51 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>51 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=51 and previousValue<>51 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>51 and previousValue<51 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Iron</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 50
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<50 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=50 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>50 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=50 and previousValue<>50 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>50 and previousValue<50 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>TIBC</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 52
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<52 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=52 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>52 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=52 and previousValue<>52 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>52 and previousValue<52 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>%Sat</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 53
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<53 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=53 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>53 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=53 and previousValue<>53 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>53 and previousValue<53 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                         LabTable = LabTable &"<tr>"
							 LabTable = LabTable &"<td align=left >Immunosup.</td>"
						  LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Sirol</font>&nbsp;</td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 37
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<37 then
									LabTable = LabTable &"<td align=center><font size=-2></font></td>"
									End If
									if objRS1("LabNum")=37 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"&nbsp;</td>"
									Elseif objRS1("LabNum")>37 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=37 and previousValue<>37 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>37 and previousValue<37 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>CSA</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 38
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<38 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=38 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>38 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=38 and previousValue<>38 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>38 and previousValue<38 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>Tacro</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 39
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<39 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=39 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>39 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=39 and previousValue<>39 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>39 and previousValue<39 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"

                        LabTable = LabTable &"<tr>"
							LabTable = LabTable &"<td align=center width=5% bgcolor=#dbdbdb><font size=-2>MMF</font></td>"
							objRS1.MoveFirst
							jDate = 0
							previousValue = 40
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<40 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End If
									if objRS1("LabNum")=40 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
								    else
								    LabTable = LabTable &objRS1("LabValue")
								    End If
								    LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>40 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								Else
									if objRS1("LabNum")=40 and previousValue<>40 then
									LabTable = LabTable &"<td align=center><font size=-2>"
									if ISNumeric(objRS1("LabValue")) then
									LabTable = LabTable &Round(objRS1("LabValue"),2)
									else
									LabTable = LabTable &objRS1("LabValue")
									End If
									LabTable = LabTable &"</font>"&objRS1("LabFlag")&"</td>"
									Elseif objRS1("LabNum")>40 and previousValue<40 then
									LabTable = LabTable &"<td align=center><font size=-2></font>&nbsp;</td>"
									End if
								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop
                        LabTable = LabTable &"</tr>"


		            	LabTable = LabTable &"</table>"


			End IF

					objRS1.Close
					Set objRS1 = Nothing


	If Request.Form("btnSubmit") = "SEND" Then


                    adCmdText = 1

				'Start building the SQL string to update  table
						strSQL = "UPDATE PharmEducation SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
                       	strSQL = strSQL & ", EduAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
                        strSQL = strSQL & ", EduAuthenticatedDate = '"&Now()&"'"
                        strSQL = strSQL & ", EduUpdates = " &Cint(Request.Form("txtEduUpdates") + 1)

					'Set the Where clause
					strSQL = strSQL & " Where (EduID =" &Request.QueryString("EduID")&") "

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

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select EduUpdates From PharmEducation Where EduID="&Request.QueryString("EduID")&" " , oConn, 1, 3


					patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("EduID")&"_"&objRS("EduUpdates")

                    objRS.Close
		            Set objRS = Nothing



			response.write Request.Form("txtNote")
			saveNote Mid(patno,1,8),Request.Form("txtNote"),"PHARMINPT^flex","Transplant Services",objRSedu("EducationDate"),"","","","","",""




	elseif Request.Form("btnSubmit") = "Save and Authenticate" or (Len(objRSedu("EduAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0) then

	If Request.Form("btnSubmit") = "Save and Authenticate" Then

	        'Set required variables
					adCmdText = 1

					'Start building the SQL string to update  table
					strSQL = "UPDATE PharmEducation SET "

					'Add the value to the SQL string

					strSQL = strSQL & " EducationDate = '"
					strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where EduID ='" & Request.Form("txtEduID")&"' "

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

					'Start building the SQL string to update table
					strSQL = "UPDATE max_adm.PharmacyEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", DischargePMH = '"& Cstr(newstr(Request.Form("txtDischargePMH")))&"'"
					strSQL = strSQL & ", DischargeCoursePO = '"& Cstr(newstr(Request.Form("txtDischargeCoursePO")))&"'"
					strSQL = strSQL & ", DischargeHomeMeds = '"& Cstr(newstr(Request.Form("txtDischargeHomeMeds")))&"'"
					strSQL = strSQL & ", DischargeMeds = '"&Cstr(newstr(Request.Form("txtDischargeMeds")))&"'"
					strSQL = strSQL & ", DischargeImmuno = '"&Cstr(newstr(Request.Form("txtDischargeImmuno")))&"'"
					strSQL = strSQL & ", DischargeVitals = '"& Cstr(newstr(Request.Form("txtDischargeVitals")))&"'"
					strSQL = strSQL & ", DischargeRespiratory = '"& Cstr(newstr(Request.Form("txtDischargeRespiratory")))&"'"
					strSQL = strSQL & ", DischargeIOData = '"& Cstr(newstr(Request.Form("txtDischargeIOData")))&"'"
					strSQL = strSQL & ", DischargeLabStudies = '"& Cstr(newstr(Request.Form("txtDischargeLabStudies")))&"'"
					strSQL = strSQL & ", DischargeHematocrits = '"& Cstr(newstr(Request.Form("txtDischargeHematocrits")))&"'"
					strSQL = strSQL & ", DischargeGlucose = '"& Cstr(newstr(Request.Form("txtDischargeGlucose")))&"'"
					strSQL = strSQL & ", DischargeOtherLabs = '"& Cstr(newstr(Request.Form("txtDischargeOtherLabs")))&"'"
					strSQL = strSQL & ", DischargeIDPlan = '"& Cstr(newstr(Request.Form("txtDischargeIDPlan")))&"'"
					strSQL = strSQL & ", DischargeMedEdu = '"& Cstr(newstr(Request.Form("txtDischargeMedEdu")))&"'"
					strSQL = strSQL & ", DischargeCV = '"& Cstr(newstr(Request.Form("txtDischargeCV")))&"'"
					strSQL = strSQL & ", DischargeHeme = '"& Cstr(newstr(Request.Form("txtDischargeHeme")))&"'"
					strSQL = strSQL & ", DischargeRenalFunction = '"& Cstr(newstr(Request.Form("txtDischargeRenalFunction")))&"'"
					strSQL = strSQL & ", DischargeLiverFunction = '"& Cstr(newstr(Request.Form("txtDischargeLiverFunction")))&"'"
					strSQL = strSQL & ", DischargeFluid = '"& Cstr(newstr(Request.Form("txtDischargeFluid")))&"'"
					strSQL = strSQL & ", DischargeBloodSugars = '"& Cstr(newstr(Request.Form("txtDischargeBloodSugars")))&"'"
					strSQL = strSQL & ", DischargeBones = '"& Cstr(newstr(Request.Form("txtDischargeBones")))&"'"
					strSQL = strSQL & ", DischargePain = '"& Cstr(newstr(Request.Form("txtDischargePain")))&"'"
					strSQL = strSQL & ", DischargeAntithrombosis = '"& Cstr(newstr(Request.Form("txtDischargeAntithrombosis")))&"'"
					strSQL = strSQL & ", DischargeLipids = '"& Cstr(newstr(Request.Form("txtDischargeLipids")))&"'"
					strSQL = strSQL & ", DischargeThyroid = '"& Cstr(newstr(Request.Form("txtDischargeThyroid")))&"'"
					strSQL = strSQL & ", DischargeGI = '"& Cstr(newstr(Request.Form("txtDischargeGI")))&"'"
					strSQL = strSQL & ", DischargeGU = '"& Cstr(newstr(Request.Form("txtDischargeGU")))&"'"
					strSQL = strSQL & ", DischargePsych = '"& Cstr(newstr(Request.Form("txtDischargePsych")))&"'"
					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					strSQL = strSQL & ", DischargePharmBenefits = '"& Cstr(newstr(Request.Form("txtDischargePharmBenefits"))) & "'"
					strSQL = strSQL & ", DischargeImmunoGoals = '"& Cstr(newstr(Request.Form("txtDischargeImmunoGoals"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where EduID ='" & Request.Form("txtEduID")&"' "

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

					'Start building the SQL string to update  table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string

					strSQL = strSQL & " Pharmacy = '"
					strSQL = strSQL & Cstr(newstr(Request.Form("txtPharmacy"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where PatientID ='" & Request.QueryString("ID")&"' "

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

					'Start building the SQL string to update  table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string

					strSQL = strSQL & " Allergies = '"
					strSQL = strSQL & Cstr(newstr(Request.Form("txtAllergies"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where ReferralID ='" & Request.Form("txtRefID")&"' "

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

	%>
	<%end if

	    If objRSEdu("Program")="Liver" then
	    Set objRS = Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * From max_adm.qPharmLDischarge Where EduID="&Request.QueryString("EduID")&" order by TxDate desc " , oConn, 1, 3
		Else
		Set objRS = Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * From max_adm.qPharmKPDischarge Where EduID="&Request.QueryString("EduID")&" order by TxDate desc " , oConn, 1, 3
		End If%>

	 <form action="PharmReDischarge.asp?ID=<%=Request.QueryString("ID")%>&EduID=<%=Request.QueryString("EduID")%>" method=post name=frmDisplay ID="Form1">
		<%if Len(objRS("EduAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0 then%>
			         Authenticated by <%=objRS("EduAuthenticatedBy")%> on <%=objRS("EduAuthenticatedDate")%>
			         <a  href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes in Mindscape</a>
			         <%If objRS("EduAuthenticatedBy")= UserRS("UserName") then %>
			         <input type=submit name="Action" value="Change" ID="Submit13">
			         <%end If%>
	   <%else %>
		<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
	   <%end if %>
		<br><br>
                    <%

                note = "<html>"
				note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")&" DOB: "&objRS2("DOB")
				note = note & "<br>UWMC Transplant "&objRSEdu("Program")&" Program - Pharmacy Progress Note - Inpt Record"
				note = note & "<br>Service Date: "&objRS("EducationDate")
				If Len(objRS("EduAuthenticatedDate"))>0  then
				note = note & "<br>MAX Clinic Note authenticated by "&objRS("EduAuthenticatedBy")&", on "&objRS("EduAuthenticatedDate")
				Else
				note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", on "&Date&" "&Time
				End If

                note = note & "<br><br><br><b><font size=+1>Transplant Pharmacist Discharge Note</font></b><br>"

                note = note & "<br><br><b>Identification:</b>"
                note = note & "<br>"&objRS2("LastName")&", "&objRS2("FirstName")&"; "&objRS2("PatientAge")&"yo "
                if objRS2("Race")="White" then
                 note = note &"caucasian "
                 else
                 note = note &objRS2("Race")
                 End If
                if objRS2("Gender")="F" then
                 note = note &" female"
                 else
                note = note &" male"
                End IF
                If objRSEdu("Program")="Liver" then
                 note = note &" s/p OLT "&objRS("TxDate")
                 Else
                 note = note &" s/p Kidney "&objRS("KidneyType")&" Transplant "&objRS("TxDate")
                 End If

                note = note & "<br><br><b>Discharge Date:</b>"
                note = note & "<br>"&objRS("EducationDate")

                If Len(objRS("DischargePMH"))>0 then
                note = note & "<br><br><b>PMH:</b>"
                note = note & "<br>"&Replace(objRS("DischargePMH"),vbCrLf,"<BR>")
                ENd If

                If Len(objRS("DischargeCoursePO"))>0 then
                note = note & "<br><br><b>Course/p/o issues:</b>"
                note = note & "<br>"&Replace(objRS("DischargeCoursePO"),vbCrLf,"<BR>")
                End If

                note = note & "<br><br><b>Insurance:</b>"
                note = note & "<br>"&objRS("PrimIns")&"; "&objRS("SecIns")
                note = note & "<br><br><b>Pharmacy Benefits:</b>"
                note = note & "<br>"&objRS("DischargePharmBenefits")

                If Len(objRS("Pharmacy"))>0 then
                note = note & "<br><br><b>Pharmacy:</b>"
                note = note & "<br>"&Replace(objRS("Pharmacy"),vbCrLf,"<BR>")
                End If

                If Len(objRS("Allergies"))>0 then
                note = note & "<br><br><b>Allergies:</b>"
                note = note & "<br>"&Replace(objRS("Allergies"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeHomeMeds"))>0  then
                note = note & "<br><br><b>Pre-transplant medications:</b>"
                note = note & "<br>"&Replace(objRS("DischargeHomeMeds"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeMeds"))>0 or Len(objRS("DischargeImmuno"))>0  then
                note = note & "<br><br><b>Current medications:</b>"
                note = note & "<br>"&Replace(objRS("DischargeImmuno"),vbCrLf,"<BR>")
                note = note & "<br>"&Replace(objRS("DischargeMeds"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeIOData"))>0 then
                note = note & "<br><br><b>Vitals/Respiratory Data</b>"
                note = note & "<br>"&Replace(objRS("DischargeIOData"),vbCrLf,"<BR>")
                End If



                note = note & "<br><br><b>Laboratory Studies (most recent results in 24 hour range)</b>"
                note = note & "<br>"&LabTable

                note = note & "<br><br><b>Clinical Assessment/Plan</b>"

                If Len(objRS("DischargeImmunoGoals"))>0 then
                note = note & "<br><br><b>Discharge Immunosup.:</b>"
                note = note & "<br>"&Replace(objRS("DischargeImmunoGoals"),vbCrLf,"<BR>")
                End If

                note = note & "<br><br><b>Immunosuppressant Induction Meds:</b>"
                Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&DateAdd("d",-1,objRS("TxDate"))&"' and '"&objRS("EducationDate")&"') and Induction = 1 order by StartDate " , oConn, 1, 3
		        If Not objRS1.EOF then
						note = note & "<Table border=1 cellpadding=0 cellspacing=0 >"
						note = note & "<tr><td>Date</td>"
						        InductionDate = 1/1/1900
					            Do While Not objRS1.EOF

						             if objRS1("StartDate")<> InductionDate then
						             note = note & "<td>"&objRS1("StartDate")&"</td>"
						             InductionDate = objRS1("StartDate")
						             end if

						       objRS1.MoveNext
							      Loop
						 note = note & "</tr>"
						 Set objRS3 = Server.CreateObject("ADODB.Recordset")
					     objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&DateAdd("d",-1,objRS("TxDate"))&"' and '"&objRS("EducationDate")&"') and Induction = 1 order by Immuno desc, StartDate" , oConn, 1, 3
					           Do While Not objRS3.EOF
						            note = note & "<tr><td>"&objRS3("Immuno")&"</td>"
    						        ImmunoName=objRS3("Immuno")

						        objRS1.MoveFirst
						        InductionDate = 1/1/1900
					            Do While Not objRS1.EOF
						             If objRS1("StartDate")<> InductionDate then

						             note = note & "<td align=center>"
						             if not objRS3.EOF then
						                   if  objRS3("immuno") = ImmunoName and objRS3("StartDate")=objRS1("StartDate") then
						                    note = note &objRS3("Dose")
						                    immunoName = objRS3("immuno")
						                    objRS3.MoveNext
						                    end if
						              end if
						             note = note & "&nbsp;</td>"
						             InductionDate = objRS1("StartDate")
						             end if

						       objRS1.MoveNext
							      Loop
						    note = note & "</tr>"
						    Loop

						    objRS3.Close
		                    Set objRS3 = Nothing

						   note = note & "</table>"

					    end if

					    objRS1.Close
	                	Set objRS1 = Nothing



                If Len(objRS("DischargeIDPlan"))>0 then
                note = note & "<br><br><b>Infectious Disease:</b>"
                note = note & "<br>"&Replace(objRS("DischargeIDPlan"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeMedEdu"))>0 then
                note = note & "<br><br><b>Medication compliance and education:</b>"
                note = note & "<br>"&Replace(objRS("DischargeMedEdu"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeCV"))>0 then
                note = note & "<br><br><b>CV</b>"
                note = note & "<br>"&Replace(objRS("DischargeCV"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeHeme"))>0 then
                note = note & "<br><br><b>Heme:</b>"
                note = note & "<br>"&Replace(objRS("DischargeHeme"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeRenalFunction"))>0 then
                note = note & "<br><br><b>Renal Function:</b>"
                note = note & "<br>"&Replace(objRS("DischargeRenalFunction"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeLiverFunction"))>0 then
                note = note & "<br><br><b>Liver Function:</b>"
                note = note & "<br>"&Replace(objRS("DischargeLiverFunction"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeFluid"))>0 then
                note = note & "<br><br><b>Fluid/Electrolytes/Nutrition:</b>"
                note = note & "<br>"&Replace(objRS("DischargeFluid"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeAntithrombosis"))>0 then
                note = note & "<br><br><b>Antithrombosis/Anticoagulation:</b>"
                note = note & "<br>"&Replace(objRS("DischargeAntithrombosis"),vbCrLf,"<BR>")
                End If


                If Len(objRS("DischargeBones"))>0 then
                note = note & "<br><br><b>Bones:</b>"
                note = note & "<br>"&Replace(objRS("DischargeBones"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeBloodSugars"))>0 then
                note = note & "<br><br><b>Blood Sugar:</b>"
                note = note & "<br>"&Replace(objRS("DischargeBloodSugars"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeLipids"))>0 then
                note = note & "<br><br><b>Lipids:</b>"
                note = note & "<br>"&Replace(objRS("DischargeLipids"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeThyroid"))>0 then
                note = note & "<br><br><b>Thyroid:</b>"
                note = note & "<br>"&Replace(objRS("DischargeThyroid"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeGI"))>0 then
                note = note & "<br><br><b>GI:</b>"
                note = note & "<br>"&Replace(objRS("DischargeGI"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargeGU"))>0 then
                note = note & "<br><br><b>GU:</b>"
                note = note & "<br>"&Replace(objRS("DischargeGU"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargePain"))>0 then
                note = note & "<br><br><b>Neuro/Pain:</b>"
                note = note & "<br>"&Replace(objRS("DischargePain"),vbCrLf,"<BR>")
                End If

                If Len(objRS("DischargePsych"))>0 then
                note = note & "<br><br><b>Psych:</b>"
                note = note & "<br>"&Replace(objRS("DischargePsych"),vbCrLf,"<BR>")
                End If

                If Len(objRS("SpecIssues"))>0 then
                note = note & "<br><br><b>Other:</b>"
                note = note & "<br>"&Replace(objRS("SpecIssues"),vbCrLf,"<BR>")
                End If




				            note = note &"<br><br><br><b>Signature Line</b>"
							If Len(objRS("EduAuthenticatedDate"))>0  then
				            note = note &"<br>Electronically Reviewed/Signed On: "&objRS("EduAuthenticatedDate")
							note = note &"<br>________________________________________________"
							note = note &"<br>By "&objRS("EduAuthenticatedBy")
							Else
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							End If
							note = note &"<br>Clinical Pharmacist, UWMC Pharmacy Services<br>Box 356015<br>Seattle, WA"
				            note = note &"</html>"
							Response.Write note%>


			                <input type="hidden" name="txtNote" value="<%=note%>" >
			                <input type="hidden" name="txtEducationDate" value="<%=objRS("EducationDate")%>" >
			                <input type="hidden" name="txtEduUpdates" value="<%=objRS("EduUpdates")%>" >
	                        </form>



			<%'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


	else


	        If Request.Form("Action") = "Update" Then


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PharmEducation SET "

					'Add the value to the SQL string

					strSQL = strSQL & " EducationDate = '"
					strSQL = strSQL & Cstr(Request.Form("txtEducationDate")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where EduID ='" & Request.Form("txtEduID")&"' "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.PharmacyEdu SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", DischargePMH = '"& Cstr(newstr(Request.Form("txtDischargePMH")))&"'"
					strSQL = strSQL & ", DischargeCoursePO = '"& Cstr(newstr(Request.Form("txtDischargeCoursePO")))&"'"
					strSQL = strSQL & ", DischargeHomeMeds = '"& Cstr(newstr(Request.Form("txtDischargeHomeMeds")))&"'"
					strSQL = strSQL & ", DischargeMeds = '"& Cstr(newstr(Request.Form("txtDischargeMeds")))&"'"
					strSQL = strSQL & ", DischargeVitals = '"& Cstr(newstr(Request.Form("txtDischargeVitals")))&"'"
					strSQL = strSQL & ", DischargeRespiratory = '"& Cstr(newstr(Request.Form("txtDischargeRespiratory")))&"'"
					strSQL = strSQL & ", DischargeIOData = '"& Cstr(newstr(Request.Form("txtDischargeIOData")))&"'"
					strSQL = strSQL & ", DischargeLabStudies = '"& Cstr(newstr(Request.Form("txtDischargeLabStudies")))&"'"
					strSQL = strSQL & ", DischargeHematocrits = '"& Cstr(newstr(Request.Form("txtDischargeHematocrits")))&"'"
					strSQL = strSQL & ", DischargeGlucose = '"& Cstr(newstr(Request.Form("txtDischargeGlucose")))&"'"
					strSQL = strSQL & ", DischargeOtherLabs = '"& Cstr(newstr(Request.Form("txtDischargeOtherLabs")))&"'"
					strSQL = strSQL & ", DischargeIDPlan = '"& Cstr(newstr(Request.Form("txtDischargeIDPlan")))&"'"
					strSQL = strSQL & ", DischargeMedEdu = '"& Cstr(newstr(Request.Form("txtDischargeMedEdu")))&"'"
					strSQL = strSQL & ", DischargeCV = '"& Cstr(newstr(Request.Form("txtDischargeCV")))&"'"
					strSQL = strSQL & ", DischargeHeme = '"& Cstr(newstr(Request.Form("txtDischargeHeme")))&"'"
					strSQL = strSQL & ", DischargeRenalFunction = '"& Cstr(newstr(Request.Form("txtDischargeRenalFunction")))&"'"
					strSQL = strSQL & ", DischargeLiverFunction = '"& Cstr(newstr(Request.Form("txtDischargeLiverFunction")))&"'"
					strSQL = strSQL & ", DischargeFluid = '"& Cstr(newstr(Request.Form("txtDischargeFluid")))&"'"
					strSQL = strSQL & ", DischargeBloodSugars = '"& Cstr(newstr(Request.Form("txtDischargeBloodSugars")))&"'"
					strSQL = strSQL & ", DischargeBones = '"& Cstr(newstr(Request.Form("txtDischargeBones")))&"'"
					strSQL = strSQL & ", DischargePain = '"& Cstr(newstr(Request.Form("txtDischargePain")))&"'"
					strSQL = strSQL & ", DischargeAntithrombosis = '"& Cstr(newstr(Request.Form("txtDischargeAntithrombosis")))&"'"
					strSQL = strSQL & ", DischargeLipids = '"& Cstr(newstr(Request.Form("txtDischargeLipids")))&"'"
					strSQL = strSQL & ", DischargeThyroid = '"& Cstr(newstr(Request.Form("txtDischargeThyroid")))&"'"
					strSQL = strSQL & ", DischargeGI = '"& Cstr(newstr(Request.Form("txtDischargeGI")))&"'"
					strSQL = strSQL & ", DischargeGU = '"& Cstr(newstr(Request.Form("txtDischargeGU")))&"'"
					strSQL = strSQL & ", DischargePsych = '"& Cstr(newstr(Request.Form("txtDischargePsych")))&"'"
					strSQL = strSQL & ", SpecIssues = '"& Cstr(newstr(Request.Form("txtSpecIssues"))) & "'"
					strSQL = strSQL & ", DischargePharmBenefits = '"& Cstr(newstr(Request.Form("txtDischargePharmBenefits"))) & "'"
					strSQL = strSQL & ", DischargeImmunoGoals = '"& Cstr(newstr(Request.Form("txtDischargeImmunoGoals"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where EduID ='" & Request.Form("txtEduID")&"' "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string

					strSQL = strSQL & " Pharmacy = '"
					strSQL = strSQL & Cstr(newstr(Request.Form("txtPharmacy"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where PatientID ='" & Request.QueryString("ID")&"' "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string

					strSQL = strSQL & " Allergies = '"
					strSQL = strSQL & Cstr(newstr(Request.Form("txtAllergies"))) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where ReferralID ='" & Request.Form("txtRefID")&"' "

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
End If


	                If objRSEdu("Program")="Liver" then
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From max_adm.qPharmLDischarge Where EduID="&Request.QueryString("EduID")&" order by TxDate desc " , oConn, 1, 3
					Else
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From max_adm.qPharmKPDischarge Where EduID="&Request.QueryString("EduID")&" order by TxDate desc " , oConn, 1, 3
					End If


' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected recipient from scroll bar
' *******************************************************************************************************

%>

				<b><font size="+1">Transplant Pharmacist Discharge Note</font></b>
				<Table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr></tr>
						<tr><form action="PharmReDischarge.asp?ID=<%=Request.QueryString("ID")%>&EduID=<%=objRS("EduID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							<td width="20%"><p><font face="Arial Black">Identification:</font></p></td>
							<td width="80%"> <%=objRS2("LastName")%>, <%=objRS2("FirstName")%>; <%=objRS2("PatientAge")%>yo <%if objRS2("Race")="White" then response.write "caucasian " else response.write objRS2("Race")&" "%> <%if objRS2("Gender")="F" then response.write "female" else response.write "male"%>
							<%If objRSEdu("Program")="Liver" then%>
                            s/p OLT <%=objRS("TxDate")%>
                            <%Else%>
                             s/p Kidney <%=objRS("KidneyType")&" Transplant "&objRS("TxDate")%>
                            <% End If%>
							</td>
						</tr>
						<tr></tr>
						<tr><td ><p><font face="Arial Black">Discharge Date:</font></p></td>
							<td ><input type=text name=txtEducationDate onBlur="validate_date(this,'EduDate')" value="<%=objRS("EducationDate")%>"  size=10></td>
						</tr>
						<tr><td ><p><font face="Arial Black">PMH:</font></p></td>
							<td></td>
						</tr>
						<%if Len(objRS("DischargePMH"))>0 then %>
						<tr>
							<td colspan="2"><textarea rows=4 cols=75 name=txtDischargePMH><%=objRS("DischargePMH")%></textarea></td>
						</tr>
						<%else %>
						<tr>
							<td colspan="2"><textarea rows=4 cols=75 name=txtDischargePMH  >
<%If objRSEdu("Program")="Liver" then %>
<%if Len(objRS("PrimDx"))>0 then response.write objRS("PrimDx")&"; "%>
<%if Len(objRS("PrimDxSpecify"))>0 then response.write objRS("PrimDxSpecify")&"; "%>
<%if Len(objRS("SecDx"))>0 then response.write objRS("SecDx")&"; "%>
<%if Len(objRS("SecDxSpecify"))>0 then response.write objRS("SecDxSpecify")&"; "%>
<%if objRS("HCCIncidental") then response.write "HCC incidental on explant; "%>
<%else %>
<%if Len(objRS("KPrimDx"))>0 then response.write objRS("KPrimDx")&"; "%>
<%if Len(objRS("KPrimDxSpecify"))>0 then response.write objRS("KPrimDxSpecify")&"; "%>
<%if Len(objRS("PPrimDx"))>0 then response.write objRS("PPrimDx")&"; "%>
<%if Len(objRS("PPrimDxSpecify"))>0 then response.write objRS("PPrimDxSpecify")&"; "%>
<%end if %>

<%if Len(objRS("OtherDx"))>0 then response.write objRS("OtherDx")&"; "%>
<%if Len(objRS("Diabetes"))>0 and objRS("Diabetes")<>"No" then response.write "Diabetes: "& objRS("Diabetes")&"; "%>
<%if Len(objRS("DialysisType"))>0 and objRS("DialysisType")<>"No Dialysis" then response.write "Dialysis: "& objRS("DialysisType")&"; "%>
<%if Len(objRS("PepticUlcer"))>0 and objRS("PepticUlcer")<>"No" then response.write "Peptic Ulcer Disease: "& objRS("PepticUlcer")&"; "%>
<%if Len(objRS("AnginaCAD"))>0 and objRS("AnginaCAD")<>"No" then response.write "Angina/CAD: "& objRS("AnginaCAD")&"; "%>
<%if objRS("SysHypertension")="Yes" then response.write "HTN; "%>
<%if objRS("CVD")="Yes" then response.write "CVD; "%>
<%if objRS("PVD")="Yes" then response.write "PVD; "%>
<%if objRS("COPD")="Yes" then response.write "COPD; "%>
<%if objRS("PE6months")="Yes" then response.write "Pulmonary Embolism; "%>
<%if Len(objRS("OtherMedHx"))>0 then response.write objRS("OtherMedHx")&"; "%>
<%if objRS("BoneDisease") then response.write "Bone Disease; "%>
<%if objRS("PulmDisease") then response.write "Pulmonary Disease; "%>
<%if objRS("CDVDisease") then response.write "Cardiovascular Disease; "%>
<%if objRS("RenalDisease") then response.write "Renal Disease; "%>
<%if Len(objRS("OtherComplication"))>0 then response.write objRS("OtherComplication")&"; "%>
<%If objRSEdu("Program")="Liver" then %>
<%else %>
<%if Len(objRS("CPRA"))>0 then response.write "CPRA: "&objRS("CPRA")&"; "%>
<%if Len(objRS("KTotalColdIschemia"))>0 then response.write "Cold Ischemia Time: "&objRS("KTotalColdIschemia")&". "%>
<%end if %>
							</textarea></td>
						</tr>
						<%end if %>
						<tr>
							<td ><p><font face="Arial Black">Course/p/o issues:</font></p></td>
							<td ><input type=text name=txtDischargeCoursePO value="<%=objRS("DischargeCoursePO")%>"  maxlength=500  size=70></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Insurance:</font></p></td>
							<td ><%=objRS("PrimIns")%>; <%=objRS("SecIns")%></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Pharmacy Benefits:</font></p></td>
							<%if len(objRS("DischargePharmBenefits"))>0 then  %>
							<td ><textarea rows=6 cols=75 name=txtDischargePharmBenefits><%=objRS("DischargePharmBenefits")%></textarea></td>
							<%else %>
							<td ><textarea rows=6 cols=75 name=txtDischargePharmBenefits>
							<%If len(objRS("PharmManager"))>0 then response.write VbCrLf&"Pharmacy Benefits Manager: "&objRS("PharmManager")%>
							<%If len(objRS("PharmBIN"))>0 then response.write VbCrLf&"BIN: "&objRS("PharmBIN")%>
							<%If len(objRS("PharmPCN"))>0 then response.write VbCrLf&"PCN: "&objRS("PharmPCN")%>
							<%If len(objRS("PharmImmuno"))>0 then response.write VbCrLf&"Immunosuppression Coverage: "&objRS("PharmImmuno")&", "&objRS("PharmImmunoDetail")%>
							<%If len(objRS("PharmOralMeds"))>0 then response.write VbCrLf&"Other Oral Meds Coverage: "&objRS("PharmOralMeds")&", "&objRS("PharmOralMedsDetail")%>
							<%If len(objRS("PharmHomeInf"))>0 then response.write VbCrLf&"Home Infusion Coverage: "&objRS("PharmHomeInf")&", "&objRS("HomeInfusion")%>
							<%If len(objRS("MedicareRxGap"))>0 then response.write VbCrLf&"Medicare Rx Gap: "&objRS("MedicareRxGap")%>
							<%If len(objRS("PharmDeductible"))>0 then response.write VbCrLf&"Pharmacy Co-Pays/Deductibles: "&objRS("PharmDeductible")%>
							<%If len(objRS("Drugs"))>0 then response.write VbCrLf&"Other: "&objRS("Drugs")%>
							</textarea></td>
							<%end if %>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Pharmacy:</font></p></td>
							<td ><input type=text name=txtPharmacy value="<%=objRS("Pharmacy")%>"  maxlength=100  size=70></td>
						</tr>
						<tr>
							<td ><p><font face="Arial Black">Allergies:</font></p></td>
							<td ><input type=text name=txtAllergies value="<%=objRS("Allergies")%>"  maxlength=100  size=70></td>
						</tr>
						<tr>
							<td colspan="2"><font face="Arial Black">Pre-transplant medications:</font></td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=10 cols=40 name=txtDischargeHomeMeds><%=objRS("DischargeHomeMeds")%></textarea></td>
						</tr>
						<tr>
							<td colspan="2">
							<%If FullAccess then%>
					             <input type=submit name=btnSubmit value="Save" >
					         <%end If%>
							<br /><font face="Arial Black">Current medications:</font></td>
						</tr>
						<tr><td colspan="2"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=objRS2("HospitalNum")%>&page=vbs/patient/medication.asp&ID=<%=objRS2("PatientID")%>>Immunosup meds entry</a></td></tr>
						<tr><td><br /></td></tr>
						<%if Len(objRS("EduAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0 then%>
						<%else%>
						<tr><td colspan="2">

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and StopDate is Null order by Immuno desc" , oConn, 1, 3
					    Dim DischargeImmuno
					    DischargeImmuno = ""
						Do While Not objRS1.EOF%>

						<%DischargeImmuno = DischargeImmuno&objRS1("Immuno")&" "&objRS1("Dose")&" "&objRS1("Frequency")&"<br>"%>

						<%objRS1.MoveNext
						Loop

						objRS1.Close
		                Set objRS1 = Nothing%>
		                <%=DischargeImmuno %>
		                 <input type=hidden name="txtDischargeImmuno" value="<%=DischargeImmuno%>" >

                        </td></tr>
                        <%end if %>
                        <tr>
							<td colspan="2"><textarea rows=10 cols=40 name=txtDischargeMeds><%=objRS("DischargeMeds")%></textarea></td>
						</tr>
						<tr><td colspan="2"><p><font face="Arial Black">Vitals/Respiratory Data/I&O Data</font></p></td>
						</tr>
						<tr>
							<td colspan="2"><textarea rows=20 cols=75 name=txtDischargeIOData><%=objRS("DischargeIOData")%></textarea></td>
						</tr>
						</tr>


						<tr><td colspan="2" ><p><font face="Arial Black">Laboratory Studies (most recent results in 24 hour range)</font></p></td>
						</tr>
						<tr><td colspan="2"><%response.write labTable %></td></tr>

						<tr><td colspan="2" ><p><font face="Arial Black">Clinical Assessment/Plan</font></p></td>
						</tr>

						<tr><td colspan="2"><p><font face="Arial Black">Discharge Immunosup.:</font>
						<br /><textarea rows=5 cols=75 name=txtDischargeImmunoGoals><%=objRS("DischargeImmunoGoals")%></textarea></td>
						</tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Immunosuppressant Induction Meds:</font></p></td>
						</tr>

						<tr><td colspan="2"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=objRS2("HospitalNum")%>&page=vbs/patient/medication.asp&ID=<%=objRS2("PatientID")%>>Immunosup meds entry</a></td></tr>
						<tr><td><br /></td></tr>


						<tr>
						<td colspan="2">
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					            objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&objRS("TxDate")&"' and '"&objRS("EducationDate")&"') and Induction = 1 order by StartDate" , oConn, 1, 3
					    If Not objRS1.EOF then  %>
						<Table border=1 cellpadding="0" cellspacing="0" >
						    <tr><td bgcolor="#dbdbdb">Date</td>

						        <%InductionDate = 1/1/1900%>
					            <%Do While Not objRS1.EOF%>


						             <%if objRS1("StartDate")<> InductionDate then %>
						             <td><%=objRS1("StartDate") %></td>
						             <%InductionDate = objRS1("StartDate")%>
						             <%end if %>


						        <%objRS1.MoveNext
							      Loop %>

						    </tr>
						    <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					            objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&objRS("TxDate")&"' and '"&objRS("EducationDate")&"') and Induction = 1 order by Immuno desc, StartDate" , oConn, 1, 3
					            %>

					             <%Do While Not objRS3.EOF%>
						             <tr><td bgcolor="#dbdbdb"><%=objRS3("Immuno")%></td>

						        <%ImmunoName=objRS3("Immuno")  %>

						        <%objRS1.MoveFirst
						        InductionDate = 1/1/1900%>
					            <%Do While Not objRS1.EOF%>


						             <%if objRS1("StartDate")<> InductionDate then %>

						             <td> <%if not objRS3.EOF then%>
						                      <%if  objRS3("immuno") = ImmunoName and objRS3("StartDate")=objRS1("StartDate") then%>
						                      <%=objRS3("Dose")%>
						                     <%immunoName = objRS3("immuno") %>
						                     <% objRS3.MoveNext%>
						                     <%end if %>
						                  <%end if %>
						             </td>

						             <%InductionDate = objRS1("StartDate")%>
						             <%end if %>


						        <%objRS1.MoveNext
							      Loop %>

						    </tr>
						    <%Loop

						    objRS3.Close
		                    Set objRS3 = Nothing%>


						    </table>

					    <%end if

					    objRS1.Close
	                	Set objRS1 = Nothing%>
						</td>
						</tr>
						<tr><td colspan="2" ><font face="Arial Black">Infectious Disease: </font>

						</tr>
						<tr>
							<td colspan="2"><textarea rows=12 cols=75 name=txtDischargeIDPlan><%=objRS("DischargeIDPlan")%></textarea></td>
						</tr>

						<tr><td colspan="2" ><p><font face="Arial Black">Medication compliance and education:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=8 cols=75 name=txtDischargeMedEdu><%=objRS("DischargeMedEdu")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">CV:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeCV><%=objRS("DischargeCV")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Heme:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeHeme><%=objRS("DischargeHeme")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Renal Function:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeRenalFunction><%=objRS("DischargeRenalFunction")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Liver Function:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeLiverFunction><%=objRS("DischargeLiverFunction")%></textarea></td></tr>
						<tr><td colspan="2" >
						<%If FullAccess then%>
					        <input type=submit name=btnSubmit value="Save" >
					    <%End If %>
						    <p><font face="Arial Black">Fluid/Electrolytes/Nutrition:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeFluid><%=objRS("DischargeFluid")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Antithrombosis/Anticoagulation:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeAntithrombosis><%=objRS("DischargeAntithrombosis")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Bones:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeBones><%=objRS("DischargeBones")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Blood Sugar:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=10 cols=75 name=txtDischargeBloodSugars><%=objRS("DischargeBloodSugars")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Lipids:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeLipids><%=objRS("DischargeLipids")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Thyroid:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeThyroid><%=objRS("DischargeThyroid")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">GI:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeGI><%=objRS("DischargeGI")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">GU:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargeGU><%=objRS("DischargeGU")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Neuro/Pain:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargePain><%=objRS("DischargePain")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Psych:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtDischargePsych><%=objRS("DischargePsych")%></textarea></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Other:</font></p></td></tr>
						<tr><td colspan="2"><textarea rows=6 cols=75 name=txtSpecIssues><%=objRS("SpecIssues")%></textarea></td></tr>
						</table>



					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
						<td>
						<%If FullAccess then%>

					    <input type=hidden name="txtEduID" value="<%=objRS("EduID")%>" >
					    <input type=hidden name="txtRefID" value="<%=objRS("ReferralID")%>" >
					    <input type=submit name=btnSubmit value="Save" >
					    <input type=submit name=btnSubmit value="Save and Authenticate" ></form></td>

			            <%End If%>
			            </td></tr>
					</table>

					<br>

			<%



		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing

End If

        'Close and dereference database objects
		objRSedu.Close
		Set objRSedu = Nothing

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		UserRS.Close
		Set UserRS=Nothing
		UserRS1.Close
		Set UserRS1=Nothing

        conn_mind.Close
		Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


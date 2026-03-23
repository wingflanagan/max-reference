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


function display_reason(deniedvalue){
    if (deniedvalue == "Denied"){
    document.getElementById("reasontext").value = "Risk of transplant surgery and immunosuppression outweigh the benefit secondary to multiple medical co morbidities including .....";
    }
}

</SCRIPT>



	</head>


		<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim myMail
					Dim objCmd
					Dim objCmd1
					dim oRS1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim rs
					Dim objRSMD
					Dim objRSSW
					Dim objRSDelete
					Dim objRSDiet
					Dim objRSTx
					Dim oConn
					Dim strValues
					Dim strSQL
					dim objRSOtherTx
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim objRSEmploy
					Dim adCmdText
					Dim objRSNurse
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim item 
					Dim adParamInput
					Dim MRN
					Dim objRSNC
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function msgStr(str,lf)
						If Len(str) > 0 Then msgStr = Replace(Replace(Replace(Replace(Replace(Replace(str,"&gt;",">"),"&lt;","<"),"&quot;","''"),"&"," and "),"#","Number "),vbcrlf,lf)
					End Function
					Dim UserRS1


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
					
					MRN = Replace(Replace(objRS2("HospitalNum"),"-",""),"#","")
					
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE Inactive=0 and EmployeeLogin = '" &Session("user_id")& "'")
%>


		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>

				<td valign="top" width="597">

					<p>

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
						<hr color="#191995">
<%

			'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

                    Set objRSNC =  Server.CreateObject("ADODB.Recordset")
					objRSNC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
                    
                
					FullAccess= UserRS("FullAccess")

                   

' *******************************************************************************************************
' * Step1: If Update is pushed
' *******************************************************************************************************
			
		

	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1
					
				
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LiverTumorConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtConfDate"))=0 Then
						strSQL = strSQL & ", ConfDate = Null"
					Else
						strSQL = strSQL & ", ConfDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtConfDate")) & "'"
					End If

					
					strSQL = strSQL & ", Requestor = '"& Cstr(newstr(Request.Form("txtRequestor"))) & "'"
					strSQL = strSQL & ", Question = '"& Cstr(newstr(Request.Form("txtQuestion"))) & "'"
					strSQL = strSQL & ", AttendIR1 = '"& Cstr(newstr(Request.Form("txtAttendIR1"))) & "'"
					strSQL = strSQL & ", AttendIR2 = '"& Cstr(newstr(Request.Form("txtAttendIR2"))) & "'"
					strSQL = strSQL & ", AttendIR3 = '"& Cstr(newstr(Request.Form("txtAttendIR3"))) & "'"
					strSQL = strSQL & ", AttendIR4 = '"& Cstr(newstr(Request.Form("txtAttendIR4"))) & "'"
					
					strSQL = strSQL & ", AttendSurgOnc1 = '"& Cstr(newstr(Request.Form("txtAttendSurgOnc1"))) & "'"
					strSQL = strSQL & ", AttendSurgOnc2 = '"& Cstr(newstr(Request.Form("txtAttendSurgOnc2"))) & "'"
					strSQL = strSQL & ", AttendSurgOnc3 = '"& Cstr(newstr(Request.Form("txtAttendSurgOnc3"))) & "'"
					strSQL = strSQL & ", AttendSurgOnc4 = '"& Cstr(newstr(Request.Form("txtAttendSurgOnc4"))) & "'"
					
					strSQL = strSQL & ", AttendTxSurg1 = '"& Cstr(newstr(Request.Form("txtAttendTxSurg1"))) & "'"
					strSQL = strSQL & ", AttendTxSurg2 = '"& Cstr(newstr(Request.Form("txtAttendTxSurg2"))) & "'"
					strSQL = strSQL & ", AttendTxSurg3 = '"& Cstr(newstr(Request.Form("txtAttendTxSurg3"))) & "'"
					strSQL = strSQL & ", AttendTxSurg4 = '"& Cstr(newstr(Request.Form("txtAttendTxSurg4"))) & "'"
					
					strSQL = strSQL & ", AttendHep1 = '"& Cstr(newstr(Request.Form("txtAttendHep1"))) & "'"
					strSQL = strSQL & ", AttendHep2 = '"& Cstr(newstr(Request.Form("txtAttendHep2"))) & "'"
					strSQL = strSQL & ", AttendHep3 = '"& Cstr(newstr(Request.Form("txtAttendHep3"))) & "'"
					strSQL = strSQL & ", AttendHep4 = '"& Cstr(newstr(Request.Form("txtAttendHep4"))) & "'"
					
					strSQL = strSQL & ", AttendRadOnc1 = '"& Cstr(newstr(Request.Form("txtAttendRadOnc1"))) & "'"
					strSQL = strSQL & ", AttendRadOnc2 = '"& Cstr(newstr(Request.Form("txtAttendRadOnc2"))) & "'"
					strSQL = strSQL & ", AttendRadOnc3 = '"& Cstr(newstr(Request.Form("txtAttendRadOnc3"))) & "'"
					strSQL = strSQL & ", AttendRadOnc4 = '"& Cstr(newstr(Request.Form("txtAttendRadOnc4"))) & "'"
					strSQL = strSQL & ", AttendOnc1 = '"& Cstr(newstr(Request.Form("txtAttendOnc1"))) & "'"
					strSQL = strSQL & ", AttendOnc2 = '"& Cstr(newstr(Request.Form("txtAttendOnc2"))) & "'"
					strSQL = strSQL & ", AttendOnc3 = '"& Cstr(newstr(Request.Form("txtAttendOnc3"))) & "'"
					strSQL = strSQL & ", AttendOnc4 = '"& Cstr(newstr(Request.Form("txtAttendOnc4"))) & "'"
					strSQL = strSQL & ", AttendRadiol1 = '"& Cstr(newstr(Request.Form("txtAttendRadiol1"))) & "'"
					strSQL = strSQL & ", AttendRadiol2 = '"& Cstr(newstr(Request.Form("txtAttendRadiol2"))) & "'"
					strSQL = strSQL & ", AttendRadiol3 = '"& Cstr(newstr(Request.Form("txtAttendRadiol3"))) & "'"
					strSQL = strSQL & ", AttendRadiol4 = '"& Cstr(newstr(Request.Form("txtAttendRadiol4"))) & "'"
					strSQL = strSQL & ", AttendPathol1 = '"& Cstr(newstr(Request.Form("txtAttendPathol1"))) & "'"
					strSQL = strSQL & ", AttendPathol2 = '"& Cstr(newstr(Request.Form("txtAttendPathol2"))) & "'"
					strSQL = strSQL & ", AttendPathol3 = '"& Cstr(newstr(Request.Form("txtAttendPathol3"))) & "'"
					strSQL = strSQL & ", AttendPathol4 = '"& Cstr(newstr(Request.Form("txtAttendPathol4"))) & "'"
					strSQL = strSQL & ", PriorTreatmt = '"& Cstr(Request.Form("txtPriorTreatmt")) & "'"
                    strSQL = strSQL & ", TreatmtHistory = '"& Cstr(newstr(Request.Form("txtTreatmtHistory"))) & "'"
					strSQL = strSQL & ", RadiologyImpressions = '" &Cstr(newstr(Request.Form("txtRadiologyImpressions"))) & "'"
					strSQL = strSQL & ", TreatmtPlan = '" &Cstr(newstr(Request.Form("txtTreatmtPlan"))) & "'"
					
					If Request.Form("txtTACE") = 1 Then
					strSQL = strSQL & ", TACE = 1 "
					Else
					strSQL = strSQL & ", TACE = 0 "
					End If
					If Request.Form("txtPercMicroAblation") = 1 Then
					strSQL = strSQL & ", PercMicroAblation = 1 "
					Else
					strSQL = strSQL & ", PercMicroAblation = 0 "
					End If
					If Request.Form("txtSorafenib") = 1 Then
					strSQL = strSQL & ", Sorafenib = 1 "
					Else
					strSQL = strSQL & ", Sorafenib = 0 "
					End If
					If Request.Form("txtExtBeamRad") = 1 Then
					strSQL = strSQL & ", ExtBeamRad = 1 "
					Else
					strSQL = strSQL & ", ExtBeamRad = 0 "
					End If
					If Request.Form("txtY90") = 1 Then
					strSQL = strSQL & ", Y90 = 1 "
					Else
					strSQL = strSQL & ", Y90 = 0 "
					End If
					If Request.Form("txtPercRFA") = 1 Then
					strSQL = strSQL & ", PercRFA = 1 "
					Else
					strSQL = strSQL & ", PercRFA = 0 "
					End If
					If Request.Form("txtOncTrial") = 1 Then
					strSQL = strSQL & ", OncTrial = 1 "
					Else
					strSQL = strSQL & ", OncTrial = 0 "
					End If
					If Request.Form("txtProtonBeam") = 1 Then
					strSQL = strSQL & ", ProtonBeam = 1 "
					Else
					strSQL = strSQL & ", ProtonBeam = 0 "
					End If
					If Request.Form("txtPercPEI") = 1 Then
					strSQL = strSQL & ", PercPEI = 1 "
					Else
					strSQL = strSQL & ", PercPEI = 0 "
					End If
					If Request.Form("txtPercIRE") = 1 Then
					strSQL = strSQL & ", PercIRE = 1 "
					Else
					strSQL = strSQL & ", PercIRE = 0 "
					End If
					If Request.Form("txtEmailIR") = 1 Then
					strSQL = strSQL & ", EmailIR = 1 "
					Else
					strSQL = strSQL & ", EmailIR = 0 "
					End If
					If Request.Form("txtEmailOnc") = 1 Then
					strSQL = strSQL & ", EmailOnc = 1 "
					Else
					strSQL = strSQL & ", EmailOnc = 0 "
					End If
					
					If Request.Form("txtEmailRadOnc") = 1 Then
					strSQL = strSQL & ", EmailRadOnc = 1 "
					Else
					strSQL = strSQL & ", EmailRadOnc = 0 "
					End If
					strSQL = strSQL & ", OncOtherPlan = '" &Cstr(newstr(Request.Form("txtOncOtherPlan"))) & "'"
					strSQL = strSQL & ", RadOncOtherPlan = '" &Cstr(newstr(Request.Form("txtRadOncOtherPlan"))) & "'"
					
					If Request.Form("txtLapRFA") = 1 Then
					strSQL = strSQL & ", LapRFA = 1 "
					Else
					strSQL = strSQL & ", LapRFA = 0 "
					End If
					
					If Request.Form("txtSurgResection") = 1 Then
					strSQL = strSQL & ", SurgResection = 1 "
					Else
					strSQL = strSQL & ", SurgResection = 0 "
					End If
					If Request.Form("txtHepConsult") = 1 Then
					strSQL = strSQL & ", HepConsult = 1 "
					Else
					strSQL = strSQL & ", HepConsult = 0 "
					End If
					If Request.Form("txtPreTxConsult") = 1 Then
					strSQL = strSQL & ", PreTxConsult = 1 "
					Else
					strSQL = strSQL & ", PreTxConsult = 0 "
					End If
					If Request.Form("txtLapPEI") = 1 Then
					strSQL = strSQL & ", LapPEI = 1 "
					Else
					strSQL = strSQL & ", LapPEI = 0 "
					End If
					If Request.Form("txtLapMicroAblation") = 1 Then
					strSQL = strSQL & ", LapMicroAblation = 1 "
					Else
					strSQL = strSQL & ", LapMicroAblation = 0 "
					End If
					If Request.Form("txtLapIRE") = 1 Then
					strSQL = strSQL & ", LapIRE = 1 "
					Else
					strSQL = strSQL & ", LapIRE = 0 "
					End If
					strSQL = strSQL & ", SurgOncOtherPlan = '" &Cstr(newstr(Request.Form("txtSurgOncOtherPlan"))) & "'"
					strSQL = strSQL & ", HepOtherPlan = '" &Cstr(newstr(Request.Form("txtHepOtherPlan"))) & "'"
					strSQL = strSQL & ", PreTxOtherPlan = '" &Cstr(newstr(Request.Form("txtPreTxOtherPlan"))) & "'"
					
					If Request.Form("txtEmailSurgOnc") = 1 Then
					strSQL = strSQL & ", EmailSurgOnc = 1 "
					Else
					strSQL = strSQL & ", EmailSurgOnc = 0 "
					End If
										
					If Request.Form("txtEmailHep") = 1 Then
					strSQL = strSQL & ", EmailHep = 1 "
					Else
					strSQL = strSQL & ", EmailHep = 0 "
					End If
					
					If Request.Form("txtEmailPreTx") = 1 Then
					strSQL = strSQL & ", EmailPreTx = 1 "
					Else
					strSQL = strSQL & ", EmailPreTx = 0 "
					End If
										

               		'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("VID")&") "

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
					
	'Save Tumor Treatment History in table
	                    
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from LiverTumorConfRx where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				
				'Delete record when date is blank
					If Len(Request.Form("txtRxDate"&objRS1("RxID")))=0 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from LiverTumorConfRx where (RxID = " &objRS1("RxID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
									
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE LiverTumorConfRx SET "

				'Add the value to the SQL string
				strSQL = strSQL & "RxDate = '"& Cstr(Request.Form("txtRxDate"&objRS1("RxID"))) & "'"
				strSQL = strSQL & ", Modality = '"& Cstr(newstr(Request.Form("txtModality"&objRS1("RxID"))))&"'"
				strSQL = strSQL & ", RxComments = '"& Cstr(newstr(Request.Form("txtRxComments"&objRS1("RxID"))))&"'"

				'Set the Where clause
				strSQL = strSQL & " Where (RxID =" & objRS1("RxID")&") "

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
				
				If Len(Request.Form("txtNewRxDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into LiverTumorConfRx (PatientID, RxDate"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&Request.Form("txtNewRxDate")&"' "

					strInsert = strInsert & ", Modality"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewModality")))&"' "
				
					strInsert = strInsert & ", RxComments"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewRxComments")))&"' "
												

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
					
	'Save Radiographic impressions in table
	                    
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from LiverTumorConfReviews where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
									
				'Delete record when date is blank
					If Len(Request.Form("txtScanDate"&objRS1("ScanID")))=0 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from LiverTumorConfReviews where (ScanID = " &objRS1("ScanID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
										
													
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE LiverTumorConfReviews SET "

				'Add the value to the SQL string
				strSQL = strSQL & "ScanDate = '"& Cstr(Request.Form("txtScanDate"&objRS1("ScanID"))) & "'"
				strSQL = strSQL & ", ScanType = '"& Cstr(newstr(Request.Form("txtScanType"&objRS1("ScanID"))))&"'"
				strSQL = strSQL & ", Impressions = '"& Cstr(newstr(Request.Form("txtImpressions"&objRS1("ScanID"))))&"'"

				'Set the Where clause
				strSQL = strSQL & " Where (ScanID =" & objRS1("ScanID")&") "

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
				
				If Len(Request.Form("txtNewScanDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into LiverTumorConfReviews (PatientID, ScanDate"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&Request.Form("txtNewScanDate")&"' "

					strInsert = strInsert & ", ScanType"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewScanType")))&"' "
				
					strInsert = strInsert & ", Impressions"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewImpressions")))&"' "
												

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
				
				
	'Save Rathologic impressions in table
	                    
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from LiverTumorConfBx where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
									
				'Delete record when date is blank
					If Len(Request.Form("txtBxDate"&objRS1("BxID")))=0 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from LiverTumorConfBx where (BxID = " &objRS1("BxID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
										
													
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE LiverTumorConfBx SET "

				'Add the value to the SQL string
				strSQL = strSQL & "BxDate = '"& Cstr(Request.Form("txtBxDate"&objRS1("BxID"))) & "'"
				strSQL = strSQL & ", BxType = '"& Cstr(newstr(Request.Form("txtBxType"&objRS1("BxID"))))&"'"
				strSQL = strSQL & ", BxImpressions = '"& Cstr(newstr(Request.Form("txtBxImpressions"&objRS1("BxID"))))&"'"

				'Set the Where clause
				strSQL = strSQL & " Where (BxID =" & objRS1("BxID")&") "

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
				
				If Len(Request.Form("txtNewBxDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into LiverTumorConfBx (PatientID, BxDate"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&Request.Form("txtNewBxDate")&"' "

					strInsert = strInsert & ", BxType"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewBxType")))&"' "
				
					strInsert = strInsert & ", BxImpressions"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewBxImpressions")))&"' "
												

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
			
				

			End If

			
' *******************************************************************************************************
' * Step2: Display the Tx Committee list of a selected patient from scrollbar
' *******************************************************************************************************
                
				
				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * from LiverTumorConf where ConfID = '"&Request.QueryString("VID")&"' ", oConn, 1, 3
					
					Dim IRList(5)
				                   
				    	                    IRList(0) = "Christopher Ingraham"
											IRList(1) = "David Shin"
											IRList(2) = "Guy Johnson"
											IRList(3) = "Sandeep Vaidya"
											IRList(4) = "Sharon Kwon"
											IRList(5) = "Wayne Monsky"
					Dim SurgOncList(1)
				                   
				    	                    SurgOncList(0) = "James Park"
											SurgOncList(1) = "Raymond Yeung"
					Dim TxSurgList(3)
				                   
				    	                    TxSurgList(0) = "Martin Montenovo"
				    	                    TxSurgList(1) = "Stephen Rayhill"
											TxSurgList(2) = "Jorge Reyes"
											TxSurgList(3) = "Lena Sibulesky"
											
									
					Dim HepList(11)
				                   
				    	                    HepList(0) = array("Kiran Bambha","kbambha@u.washington.edu")
											HepList(1) = array("Renuka Bhattacharya","renuka@u.washington.edu")
											HepList(2) = array("Scott Biggins"	,"bigginss@u.washington.edu")												
											HepList(3) = array("Robert Carithers","doctorc@u.washington.edu")
											HepList(4) = array("Rex Cheng","rcheng@medicine.washington.edu")
											HepList(5) = array("Marie Hawley","mhawley@medicine.washington.edu")
											HepList(6) = array("Charles Landis","landiscs@u.washington.edu")
											HepList(7) = array("Anne Larson","amlarson@u.washington.edu")
											HepList(8) = array("Iris Liou","irisl@medicine.washington.edu")
											HepList(9) = array("Min Lyou","mlyou720@u.washington.edu")
											HepList(10) = array("Sean Rossiter","rossiter@u.washington.edu")
											HepList(11) = array("Lei Yu","leiy@medicine.washington.edu")
					Dim RadOncList(1)
				                   
				    	                    RadOncList(0) = "Smith Apisarnthanarax"
											RadOncList(1) = ""		
					Dim OncList(1)
				                   
				    	                    OncList(0) = "William Harris"
											OncList(1) = "Kit Wong"
											
					Dim RadiolList(6)
				                   
				    	                    RadiolList(0) = "Puneet Bhargava"
											RadiolList(1) = "Carlos Cuevas"	
											RadiolList(2) = "Sooah Kim"	
											RadiolList(3) = "Orpheus Kolokythas"	
											RadiolList(4) = "Jean Lee"
											RadiolList(5) = "Ryan OMalley"
											RadiolList(6) = "Udo Schmiedl"
					Dim PatholList(1)
				                   
				    	                    PatholList(0) = "Matthew Yeh"
											PatholList(1) = ""																						
					%>
            <h2>Liver Tumor Board - Panel Summary Minutes</h2>
            <hr />
				
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td bgcolor="#dbdbdb" width="20%">
						    <form action="liverTumorForm.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=objRS("ConfID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
						 
								<font face="Arial Black">Conference Date </font></td>
								<td width="15%"><input type=text name=txtConfDate onBlur="validate_date(this,'Conference Date')" maxlength=10 size=9 value=<%=objRS("ConfDate")%> ID="Text2"></td>
								<td width="15%" bgcolor="#dbdbdb"><font face="Arial Black">Requestor</font></td>
								<td width="50%">
								 <select name=txtRequestor>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item(0)%>" <% If objRS("Requestor")=item(0) Then Response.Write "Selected"%>><%=item(0)%></option>
                                     <%Next%>
							        </select>
								
								</td>
									

							</td>
						</tr>
						
						<tr>
								<td bgcolor="#dbdbdb">Question:</td>
								<td colspan="3"><textarea rows=8 cols=75 name=txtQuestion ID="Textarea2"><%=objRS("Question")%></textarea></td>
						</tr>
						</table>
						<hr />
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td><font face="Arial Black">Medical History</font></td></tr>
						<tr>
								<td><textarea rows=8 cols=90 name="txtTreatmtHistory" ><%=objRS("TreatmtHistory")%></textarea></td>
						</tr>
						</table>
						<hr />
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td><font face="Arial Black">Attendees</font></td></tr>
						<tr>
								<td width="25%" bgcolor="#dbdbdb">IR</td>
								<td width="25%" bgcolor="#dbdbdb">Surg. Oncology</td>
								<td width="25%" bgcolor="#dbdbdb">Hepatology</td>
								<td width="25%" bgcolor="#dbdbdb">Tx Surgery</td>
								
						</tr>
						<tr>
								<td >
								    <select name=txtAttendIR1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in IRList	%>
							        <option value="<%=item%>" <% If objRS("AttendIR1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendSurgOnc1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in SurgOncList	%>
							        <option value="<%=item%>" <% If objRS("AttendSurgOnc1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendHep1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item(0)%>" <% If objRS("AttendHep1")=item(0) Then Response.Write "Selected"%>><%=item(0)%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendTxSurg1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in TxSurgList	%>
							        <option value="<%=item%>" <% If objRS("AttendTxSurg1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								
						</tr>
						<tr>
								<td >
								    <select name=txtAttendIR2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in IRList	%>
							        <option value="<%=item%>" <% If objRS("AttendIR2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendSurgOnc2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in SurgOncList	%>
							        <option value="<%=item%>" <% If objRS("AttendSurgOnc2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendHep2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item(0)%>" <% If objRS("AttendHep2")=item(0) Then Response.Write "Selected"%>><%=item(0)%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendTxSurg2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in TxSurgList	%>
							        <option value="<%=item%>" <% If objRS("AttendTxSurg2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								
						</tr>
						<tr>
								<td >
								    <select name=txtAttendIR3>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in IRList	%>
							        <option value="<%=item%>" <% If objRS("AttendIR3")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td ><input type=text name="txtAttendSurgOnc3" size=17  maxlength=50 value="<%=objRS("AttendSurgOnc3")%>"></td>
								<td >
								    <select name=txtAttendHep3>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item(0)%>" <% If objRS("AttendHep3")=item(0) Then Response.Write "Selected"%>><%=item(0)%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendTxSurg3>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in TxSurgList	%>
							        <option value="<%=item%>" <% If objRS("AttendTxSurg3")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								
						</tr>
						<tr>
								<td ><input type=text name="txtAttendIR4" size=17  maxlength=50 value="<%=objRS("AttendIR4")%>"></td>
								<td ><input type=text name="txtAttendSurgOnc4" size=17  maxlength=50 value="<%=objRS("AttendSurgOnc4")%>"></td>
								<td >
								    <select name=txtAttendHep4>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item(0)%>" <% If objRS("AttendHep4")=item(0) Then Response.Write "Selected"%>><%=item(0)%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendTxSurg4>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in TxSurgList	%>
							        <option value="<%=item%>" <% If objRS("AttendTxSurg4")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
						</tr>
                        <tr>
								<td bgcolor="#dbdbdb">Rad Onc</td>
								<td  bgcolor="#dbdbdb">Oncology</td>
								<td  bgcolor="#dbdbdb">Radiology</td>
								<td  bgcolor="#dbdbdb">Pathology</td>
								
						</tr>
						<tr>
								<td >
								    <select name=txtAttendRadOnc1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in RadOncList	%>
							        <option value="<%=item%>" <% If objRS("AttendRadOnc1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendOnc1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in OncList	%>
							        <option value="<%=item%>" <% If objRS("AttendOnc1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendRadiol1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in RadiolList	%>
							        <option value="<%=item%>" <% If objRS("AttendRadiol1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendPathol1>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in PatholList	%>
							        <option value="<%=item%>" <% If objRS("AttendPathol1")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								
						</tr>
						<tr>
								<td >
								    <select name=txtAttendRadOnc2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in RadOncList	%>
							        <option value="<%=item%>" <% If objRS("AttendRadOnc2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendOnc2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in OncList	%>
							        <option value="<%=item%>" <% If objRS("AttendOnc2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendRadiol2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in RadiolList	%>
							        <option value="<%=item%>" <% If objRS("AttendRadiol2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								<td >
								    <select name=txtAttendPathol2>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in PatholList	%>
							        <option value="<%=item%>" <% If objRS("AttendPathol2")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
								</td>
								
						</tr>
						<tr>
								<td ><input type=text name="txtAttendRadOnc3" size=17  maxlength=50 value="<%=objRS("AttendRadOnc3")%>"></td>
								<td ><input type=text name="txtAttendOnc3" size=17  maxlength=50 value="<%=objRS("AttendOnc3")%>"></td>
								
								<td >
								    <select name=txtAttendRadiol3>
							        <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in RadiolList	%>
							        <option value="<%=item%>" <% If objRS("AttendRadiol3")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
							        </select>
							        <br /><input type=text name="txtAttendRadiol4" size=17  maxlength=50 value="<%=objRS("AttendRadiol4")%>">
								</td>
								<td ><input type=text name="txtAttendPathol3" size=17  maxlength=50 value="<%=objRS("AttendPathol3")%>"></td>
								
								
						</tr>
						
						

					</table>

        <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select * from LiverTumorConfRx where PatientID = '"&Request.QueryString("ID")&"' order by RxDate desc ", oConn, 1, 3 %>

						<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td  ><font face="Arial Black">Tumor Treatment History</font></td>
								
						</tr>
						<tr></tr>
						<tr><td ><input type=checkbox name="txtPriorTreatmt" value="No" <% If objRS("PriorTreatmt")="No" Then Response.Write "CHECKED"%>>No Prior Treatment</td>
						</tr>		
						<tr><td>
						    <table>
						    <tr>
						        <td bgcolor="#dbdbdb">Date of Rx<font color="Red">*</font></td>
						        <td bgcolor="#dbdbdb">Modality</td>
						        <td bgcolor="#dbdbdb">Comment</td>
						    </tr>
						     <tr>
						        <td><input type=text name=txtNewRxDate onBlur="validate_date(this,'Date of Rx')" maxlength=10 size=9 ></td>
						        <td>
						        <Select name="txtNewModality">
											<Option value="">
											<Option >External Beam Radiation
											<Option >Lap IRE
											<Option>Lap microwave ablation
											<Option >Lap PEI
											<Option >Lap RFA
											<Option>Perc IRE
											<Option>Perc microwave ablation
											<Option>Perc PEI
											<Option>Perc RFA
											<Option>Proton Beam Therapy
											<Option>Sorafenib
											<Option>Surgical resection
											<Option>TACE
											<Option>Y-90
											</Select>
						        </td>
						        <td><textarea rows=5 cols=55 name="txtNewRxComments" ></textarea></td>
						    </tr>
						    <%Do While Not objRS1.EOF %>
						    <tr>
						        <td><input type=text name=txtRxDate<%=objRS1("RxID")%> onBlur="validate_date(this,'Date of Rx')" maxlength=10 size=9 value=<%=objRS1("RxDate")%>></td>
						        <td><input type=text name="txtModality<%=objRS1("RxID")%>"  maxlength=100 size=20 value="<%=objRS1("Modality")%>"></td>
						        <td><textarea rows=5 cols=55 name="txtRxComments<%=objRS1("RxID")%>" ><%=objRS1("RxComments")%></textarea></td>
						    </tr>
						    <%objRS1.MoveNext
					        Loop %>
						    </table>
						</td>
						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing %>
						
						</table>

					<hr>
        <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select * from LiverTumorConfReviews where PatientID = '"&Request.QueryString("ID")&"' order by ScanDate desc ", oConn, 1, 3 %>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td  ><font face="Arial Black">Radiographic Impressions</font></td>

						</tr>
						<tr>
						    <td><table>
						    <tr>
						        <td bgcolor="#dbdbdb">Date of Scan Reviewed<font color="Red">*</font></td>
						        <td bgcolor="#dbdbdb">Type of Scan</td>
						        <td bgcolor="#dbdbdb">Impressions</td>
						    </tr>
						     <tr>
						        <td><input type=text name=txtNewScanDate onBlur="validate_date(this,'Scan Date')" maxlength=10 size=9 ></td>
						        <td><input type=text name="txtNewScanType"  maxlength=100 size=20 ></td>
						        <td><textarea rows=5 cols=55 name="txtNewImpressions" ></textarea></td>
						    </tr>
						    <%Do While Not objRS1.EOF %>
						    <tr>
						        <td><input type=text name=txtScanDate<%=objRS1("ScanID")%> onBlur="validate_date(this,'Scan Date')" maxlength=10 size=9 value=<%=objRS1("ScanDate")%>></td>
						        <td><input type=text name="txtScanType<%=objRS1("ScanID")%>"  maxlength=100 size=20 value="<%=objRS1("ScanType")%>"></td>
						        <td><textarea rows=5 cols=55 name="txtImpressions<%=objRS1("ScanID")%>" ><%=objRS1("Impressions")%></textarea></td>
						    </tr>
						    <%objRS1.MoveNext
					        Loop %>
						    </table>
						 </td>
						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing %>
						
						</table>

					<hr>
					
					 <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select * from LiverTumorConfBx where PatientID = '"&Request.QueryString("ID")&"' order by BxDate desc ", oConn, 1, 3 %>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td  ><font face="Arial Black">Pathologic Impressions</font></td>

						</tr>
						<tr>
						    <td><table>
						    <tr>
						        <td bgcolor="#dbdbdb">Date of Biopsy<font color="Red">*</font></td>
						        <td bgcolor="#dbdbdb">Specimen Type</td>
						        <td bgcolor="#dbdbdb">Impressions</td>
						    </tr>
						     <tr>
						        <td><input type=text name=txtNewBxDate onBlur="validate_date(this,'Bx Date')" maxlength=10 size=9 ></td>
						        <td><input type=text name="txtNewBxType"  maxlength=100 size=20 ></td>
						        <td><textarea rows=5 cols=55 name="txtNewBxImpressions" ></textarea></td>
						    </tr>
						    <%Do While Not objRS1.EOF %>
						    <tr>
						        <td><input type=text name=txtBxDate<%=objRS1("BxID")%> onBlur="validate_date(this,'Bx Date')" maxlength=10 size=9 value=<%=objRS1("BxDate")%>></td>
						        <td><input type=text name="txtBxType<%=objRS1("BxID")%>"  maxlength=100 size=20 value="<%=objRS1("BxType")%>"></td>
						        <td><textarea rows=5 cols=55 name="txtBxImpressions<%=objRS1("BxID")%>" ><%=objRS1("BxImpressions")%></textarea></td>
						    </tr>
						    <%objRS1.MoveNext
					        Loop %>
						    </table>
						 </td>
						</tr>
						<%objRS1.Close
						Set objRS1 = Nothing %>
						
						</table>

					<hr>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
								<td  ><font face="Arial Black">Treatment Recommendations/Plan</font></td>

						</tr>
						<tr>
						    <td><table>
						    <tr>
						        <td bgcolor="#dbdbdb" colspan="2">Interventional Radiology</td>
						        <td bgcolor="#dbdbdb">Oncology</td>
						        <td bgcolor="#dbdbdb">Radiation Oncology</td>
						    </tr>
						    
						    <tr>
						        <td width="15%" ><input type=checkbox name="txtTACE" value=1 <% If objRS("TACE") Then Response.Write "CHECKED"%>>TACE</td>
						        <td width="30%" ><input type=checkbox name="txtPercMicroAblation" value=1 <% If objRS("PercMicroAblation") Then Response.Write "CHECKED"%>>Perc microwave ablation</td>
						        <td width="25%" ><input type=checkbox name="txtSorafenib" value=1 <% If objRS("Sorafenib") Then Response.Write "CHECKED"%>>Sorafenib</td>
						        <td width="30%" ><input type=checkbox name="txtExtBeamRad" value=1 <% If objRS("ExtBeamRad") Then Response.Write "CHECKED"%>>External Beam Radiation</td>
						     </tr>
						     <tr><td><input type=checkbox name="txtY90" value=1 <% If objRS("Y90") Then Response.Write "CHECKED"%>>Y-90</td>
						         <td ><input type=checkbox name="txtPercRFA" value=1 <% If objRS("PercRFA") Then Response.Write "CHECKED"%>>Perc RFA</td>
						         <td><input type=checkbox name="txtOncTrial" value=1 <% If objRS("OncTrial") Then Response.Write "CHECKED"%>>Clinical Trial</td>
						         <td ><input type=checkbox name="txtProtonBeam" value=1 <% If objRS("ProtonBeam") Then Response.Write "CHECKED"%>>Proton Beam Therapy</td>
						     </tr>
						     
						    <tr><td ><input type=checkbox name="txtPercPEI" value=1 <% If objRS("PercPEI") Then Response.Write "CHECKED"%>>Perc PEI</td>
						         <td ><input type=checkbox name="txtPercIRE" value=1 <% If objRS("PercIRE") Then Response.Write "CHECKED"%>>Perc IRE</td>
						        <td>Other:<input type=text name="txtOncOtherPlan"  maxlength=1000 size=18 value="<%=objRS("OncOtherPlan")%>" ></td>
						        <td>Other:<input type=text name="txtRadOncOtherPlan"  maxlength=1000 size=18 value="<%=objRS("RadOncOtherPlan")%>" ></td>
						    </tr>
						    <tr>
						        <td colspan="2"><input type=checkbox name="txtEmailIR" value=1 <% If objRS("EmailIR") Then Response.Write "CHECKED"%>><font color= "green">Email Rob or Sarah <i>irrnc@uw.edu</i></td>
						        <td ></td>
						        <td ></td>
						    </tr>
						     <tr>
						        <td colspan="2" bgcolor="#dbdbdb">Surgical Oncology</td>
						        <td bgcolor="#dbdbdb">Hepatology</td>
						        <td bgcolor="#dbdbdb">Pre-Liver Transplant</td>
						    </tr>
						    
						    <tr>
						        <td ><input type=checkbox name="txtLapRFA" value=1 <% If objRS("LapRFA") Then Response.Write "CHECKED"%>>Lap RFA</td>
						        <td ><input type=checkbox name="txtSurgResection" value=1 <% If objRS("SurgResection") Then Response.Write "CHECKED"%>>Surgical resection</td>
						        <td ><input type=checkbox name="txtHepConsult" value=1 <% If objRS("HepConsult") Then Response.Write "CHECKED"%>>Clinic Consult</td>
						        <td ><input type=checkbox name="txtPreTxConsult" value=1 <% If objRS("PreTxConsult") Then Response.Write "CHECKED"%>>Clinic Consult</td>
						    </tr>
						     <tr>
						        <td ><input type=checkbox name="txtLapPEI" value=1 <% If objRS("LapPEI") Then Response.Write "CHECKED"%>>Lap PEI</td>
						        <td ><input type=checkbox name="txtLapMicroAblation" value=1 <% If objRS("LapMicroAblation") Then Response.Write "CHECKED"%>>Lap microwave ablation</td>
						        <td ></td>
						        <td ></td>
						    </tr>
						    <tr><td ><input type=checkbox name="txtLapIRE" value=1 <% If objRS("LapIRE") Then Response.Write "CHECKED"%>>Lap IRE</td>
						        <td >Other:<input type=text name=txtSurgOncOtherPlan  maxlength=1000 size=18 value="<%=objRS("SurgOncOtherPlan")%>"></td>
						        <td>Other:<input type=text name=txtHepOtherPlan maxlength=1000 size=18 value="<%=objRS("HepOtherPlan")%>"></td>
						        <td>Other:<input type=text name=txtPreTxOtherPlan  maxlength=1000 size=18 value="<%=objRS("PreTxOtherPlan")%>"></td>
						    </tr>
						    <tr>
						        <td colspan="2"><input type=checkbox name="txtEmailSurgOnc" value=1 <% If objRS("EmailSurgOnc") Then Response.Write "CHECKED"%>><font color= "green">Email Jan Thomas <i>janlt@uw.edu</i></td>
						        <td ><input type=checkbox name="txtEmailHep" value=1 <% If objRS("EmailHep") Then Response.Write "CHECKED"%>><font color= "green">Email Arianna Espin <i>aespin15@uw.edu</i></td>
						        <td ><input type=checkbox name="txtEmailPreTx" value=1 <% If objRS("EmailPreTx") Then Response.Write "CHECKED"%>><font color= "green">Email Stephanie Hager <i>sthager2@uw.edu</i></td>
						    </tr>
						    </table> </td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Plan/Impression :<br />
								<textarea rows=10 cols=95 name="txtTreatmtPlan" ><%=objRS("TreatmtPlan")%></textarea>
								<br />
								<%if Len(objRS("MinutesAuthDate"))>0 then response.write "" else response.write "<i>Plan/Impression posted automatically in Communications screen when note is authenticated</i>"%></td>
						</tr>
						</table>
						
						<hr color="#191995">



					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
								
								</form>
					
					<%
					Dim MailTo, msg, MailCC
					
					MailCC=""
					FOR EACH item in HepList
					If objRS("Requestor")=item(0) Then
					MailCC = item(1)
					End If
					Next
					
					
					MailTo=userRS1("Email")
					If objRS("EmailIR") then MailTo = MailTo &"; irrnc@uw.edu"
					If objRS("EmailSurgOnc") then MailTo = MailTo &"; janlt@uw.edu"
					If objRS("EmailHep") then MailTo = MailTo &"; aespin15@uw.edu"
					If objRS("EmailPreTx") then MailTo = MailTo &"; sthager2@uw.edu"
					If objRS("EmailRadOnc") then MailTo = MailTo &"; "
					If objRS("EmailOnc") then MailTo = MailTo &"; "
					
					msg="The following needs to be scheduled for the patient: "	
					If objRS("TACE") then msg = msg &"%0D%0A TACE"
					If objRS("PercMicroAblation") then msg = msg &"%0D%0A Perc Microwave Ablation"
					If objRS("Y90") then msg = msg &"%0D%0A Y-90"
					If objRS("PercRFA") then msg = msg &"%0D%0A Perc RFA, "
					If objRS("PercPEI") then msg = msg &"%0D%0A Perc PEI, "
					If objRS("PercIRE") then msg = msg &"%0D%0A Perc IRE, "
					If objRS("Sorafenib") then msg = msg &"%0D%0A Sorafenib, "
					If objRS("OncTrial") then msg = msg &"%0D%0A Clinical Oncology Trial, "
					If Len(objRS("OncOtherPlan"))>0 then msg = msg &"%0D%0A"& objRS("OncOtherPlan")&", "
					If objRS("ExtBeamRad") then msg = msg &"%0D%0A External Beam Radiation, "
					If objRS("ProtonBeam") then msg = msg &"%0D%0A Proton Beam Therapy, "
					If Len(objRS("RadOncOtherPlan"))>0 then msg = msg &"%0D%0A"&objRS("RadOncOtherPlan")&", "
					If objRS("LapRFA") then msg = msg &"%0D%0A Lap RFA, "
					If objRS("LapPEI") then msg = msg &"%0D%0A Lap PEI, "
					If objRS("LapIRE") then msg = msg &"%0D%0A Lap IRE, "
					If objRS("LapMicroAblation") then msg = msg &"%0D%0A Lap Microwave Ablation, "
					If objRS("SurgResection") then msg = msg &"%0D%0A Surgical Resection, "
					If Len(objRS("SurgOncOtherPlan"))>0 then msg = msg &"%0D%0A"&objRS("SurgOncOtherPlan")&", "
					If objRS("HepConsult") then msg = msg &"%0D%0A Hepatology Consult, "
					If Len(objRS("HepOtherPlan"))>0 then msg = msg &"%0D%0A"&objRS("HepOtherPlan")&", "
					If objRS("PreTxConsult") then msg = msg &"%0D%0A Pre-Liver Transplant Consult, "
					If Len(objRS("PreTxOtherPlan"))>0 then msg = msg &"%0D%0A"&objRS("PreTxOtherPlan")&", "
					
					If Len(objRS("TreatmtPlan"))>0 then msg = msg &"%0D%0A%0D%0A Other treatment plan: "&objRS("TreatmtPlan")
					%>
								
									<td><a href="mailto:<%=MailTo%>?subject=You have a message in MAX&cc=<%=MailCC%>&body=From Liver Tumor Board on <%=objRS("ConfDate")%> for patient <%=newstr(objRS2("Firstname"))&" "&objRS2("Lastname")%> U<%=MRN%>%0D%0A%0D%0A<%=msgStr(msg,"%0D%0A")%>">Open Email to Schedulors</a></td>
					
					
					<%if Len(objRS("MinutesAuthDate"))>0 then %>
						        	<td><i><%="Summary Note authenticated on " &objRS("MinutesAuthDate")&" by "&objRS("MinutesAuthBy")%></i></td>
						        <%else %>
						            <td><form target="minutes" action="../reports/LiverTumorSummary.asp?ID=<%=Request.QueryString("ID")%>&Conf=<%=objRS("ConfID")%>" method=post name=frmDisplay ID="Form10">
						            <input type=submit name=btnSubmit value="Preview ORCA/Mind Note" ID="Submit8"></form></td>
						        <%end if %> 
					
						</tr>
						
					</table>

		<%			'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
				
				    UserRS1.Close
					Set UserRS1=Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		UserRS.Close
		Set UserRS=Nothing
		
		objRSNC.Close
		Set objRSNC = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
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
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim labresult
					labresult = ""
					Dim labresultBil
					labresultBil = ""
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim mindRS
					Dim mindRS1
					Dim objParm
					Dim objParm1
					Dim maxlabsdate
                	Dim maxOrigin
                    Dim MRN
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim adInteger
					Dim adParamInput
					Dim conn_mind
					Dim conn_mindh
					Dim strVisitType
					Dim PreviousSeenDate
					PreviousSeenDate = "1/1/2000"
					strVisitType = ""
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


                    Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					If objRS2("VisitType") = "3 months followup" or objRS2("VisitType") = "6 months followup" or objRS2("VisitType") = "1 year followup" or objRS2("VisitType") = "2 years followup" or objRS2("VisitType") = "3 years followup" or objRS2("VisitType") = "4 years followup" or objRS2("VisitType") = "5 years followup" then
					strVisitType = "under5yrs"
					End If


					 %>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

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

					<p>
					<%


					Dim UserSSN
					Dim ViewSSN
					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = oConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
						If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
							Else
						ViewSSN=FALSE
						End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing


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

						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b>SSN: <%If ViewSSN then response.Write objRS2("SSN") else response.Write "###-##-"&Right(objRS2("SSN"),4)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b>State: <%=objRS2("State")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>Zip: <%=objRS2("Zip")%></b></Font></td>
							</tr>
					</table>
					<hr>


				<%


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", Center = '"& Cstr(Request.Form("txtCenter"))&"'"

					If Len(Request.Form("cboProviderID"))=0 Then
						strSQL = strSQL & ", PhysicianID = Null"
					Else
						strSQL = strSQL & ", PhysicianID = "& CInt(Request.Form("cboProviderID"))
					End If
					strSQL = strSQL & ", UnosPatientStatus = '" &Cstr(Request.Form("txtUnosPatientStatus")) & "' "
					If Len(Request.Form("txtVisitDate"))=0 Then
						strSQL = strSQL & ", VisitDate = Null"
					Else
						strSQL = strSQL & ", VisitDate = '"& Cstr(Request.Form("txtVisitDate"))&"'"
					End If
					strSQL = strSQL & ", Hospitalized = '" &Cstr(Request.Form("txtHospitalized")) & "' "
					strSQL = strSQL & ", FunctionStatus = '" &Cstr(Request.Form("txtFunctionStatus")) & "' "

					strSQL = strSQL & ", LGraft = '" &Cstr(Request.Form("txtLGraft")) & "' "
					strSQL = strSQL & ", LGraftPrimNonFunction = '" &Cstr(Request.Form("txtLGraftPrimNonFunction")) & "' "
					strSQL = strSQL & ", LGraftHepArtThrombosis = '" &Cstr(Request.Form("txtLGraftHepArtThrombosis")) & "' "
					strSQL = strSQL & ", LGraftVascThombosis = '" &Cstr(Request.Form("txtLGraftVascThombosis")) & "' "
					strSQL = strSQL & ", LGraftDenovoHep = '" &Cstr(Request.Form("txtLGraftDenovoHep")) & "' "
					strSQL = strSQL & ", LGraftRecHep = '" &Cstr(Request.Form("txtLGraftRecHep")) & "' "
					strSQL = strSQL & ", LGraftRecDisease = '" &Cstr(Request.Form("txtLGraftRecDisease")) & "' "
					strSQL = strSQL & ", LGraftAcuteRej = '" &Cstr(Request.Form("txtLGraftAcuteRej")) & "' "
					strSQL = strSQL & ", LGraftChroRej = '" &Cstr(Request.Form("txtLGraftChroRej")) & "' "
					strSQL = strSQL & ", LGraftInfection = '" &Cstr(Request.Form("txtLGraftInfection")) & "' "
					strSQL = strSQL & ", LGraftDiffCholangio = '" &Cstr(Request.Form("txtLGraftDiffCholangio")) & "' "

					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", LabDate = Null"
					Else
						strSQL = strSQL & ", LabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					If Len(Request.Form("txtSerumCr"))>0 Then
						strSQL = strSQL & ", SerumCr = "& CDbl(Request.Form("txtSerumCr"))
					End If
					If Len(Request.Form("txtBilirubin"))>0 Then
						strSQL = strSQL & ", Bilirubin = "& CDbl(Request.Form("txtBilirubin"))
					End If
					strSQL = strSQL & ", DiabetesOnset = '" &Cstr(Request.Form("txtDiabetesOnset")) & "' "
					strSQL = strSQL & ", Insulin = '" &Cstr(Request.Form("txtInsulin")) & "' "
					strSQL = strSQL & ", LRejectionEpisode = '" &Cstr(Request.Form("txtLRejectionEpisode")) & "' "
					strSQL = strSQL & ", IRejectionEpisode = '" &Cstr(Request.Form("txtIRejectionEpisode")) & "' "
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "' "
					strSQL = strSQL & ", MalDonorRelated = '" &Cstr(Request.Form("txtMalDonorRelated")) & "' "
					strSQL = strSQL & ", MalReccTumor = '" &Cstr(Request.Form("txtMalReccTumor")) & "' "
					strSQL = strSQL & ", MalNovoTumor = '" &Cstr(Request.Form("txtMalNovoTumor")) & "' "
					strSQL = strSQL & ", MalLymph = '" &Cstr(Request.Form("txtMalLymph")) & "' "
					strSQL = strSQL & ", AntiRejMed = '" &Cstr(Request.Form("txtAntiRejMed")) & "' "

					strSQL = strSQL & ", KGraft = '" &Cstr(Request.Form("txtKGraft")) & "' "
					strSQL = strSQL & ", KRejectionEpisode = '" &Cstr(Request.Form("txtKRejectionEpisode")) & "' "
					strSQL = strSQL & ", Dialysis = '" &Cstr(Request.Form("txtDialysis")) & "' "
					strSQL = strSQL & ", KGraftFailureCause = '" &Cstr(Request.Form("txtKGraftFailureCause")) & "' "
					strSQL = strSQL & ", KGraftFailureSpecify = '" &Cstr(Request.Form("txtKGraftFailureSpecify")) & "' "
					strSQL = strSQL & ", ReTxOrgan = '" &Cstr(Request.Form("txtReTxOrgan")) & "' "
					strSQL = strSQL & ", PGraft = '" &Cstr(Request.Form("txtPGraft")) & "' "
					strSQL = strSQL & ", PGraftVascThombosis = '" &Cstr(Request.Form("txtPGraftVascThombosis")) & "' "
					strSQL = strSQL & ", PGraftInfection = '" &Cstr(Request.Form("txtPGraftInfection")) & "' "
					strSQL = strSQL & ", PGraftBleeding = '" &Cstr(Request.Form("txtPGraftBleeding")) & "' "
					strSQL = strSQL & ", PGraftAnastLeak = '" &Cstr(Request.Form("txtPGraftAnastLeak")) & "' "
					strSQL = strSQL & ", PGraftAcuteRej = '" &Cstr(Request.Form("txtPGraftAcuteRej")) & "' "
					strSQL = strSQL & ", PGraftChroRej = '" &Cstr(Request.Form("txtPGraftChroRej")) & "' "
					strSQL = strSQL & ", PGraftIsletitis = '" &Cstr(Request.Form("txtPGraftIsletitis")) & "' "
					strSQL = strSQL & ", PGraftPancreatitis = '" &Cstr(Request.Form("txtPGraftPancreatitis")) & "' "
					strSQL = strSQL & ", PGraftNonCompliance = '" &Cstr(Request.Form("txtPGraftNonCompliance")) & "' "
					If Len(Request.Form("txtDateInsulin"))=0 Then
						strSQL = strSQL & ", DateInsulin = Null"
					Else
						strSQL = strSQL & ", DateInsulin = '"& Cstr(Request.Form("txtDateInsulin"))&"'"
					End If
					strSQL = strSQL & ", MedSugar = '" &Cstr(Request.Form("txtMedSugar")) & "' "
					strSQL = strSQL & ", MethodInsulin = '" &Cstr(Request.Form("txtMethodInsulin")) & "' "
					strSQL = strSQL & ", MethodDiet = '" &Cstr(Request.Form("txtMethodDiet")) & "' "
					strSQL = strSQL & ", MethodNoTreat = '" &Cstr(Request.Form("txtMethodNoTreat")) & "' "
					strSQL = strSQL & ", Conversion = '" &Cstr(Request.Form("txtConversion")) & "' "
					If Len(Request.Form("txtDateConversion"))=0 Then
						strSQL = strSQL & ", DateConversion = Null"
					Else
						strSQL = strSQL & ", DateConversion = '"& Cstr(Request.Form("txtDateConversion"))&"'"
					End If
					strSQL = strSQL & ", Pancreatitis = '" &Cstr(Request.Form("txtPancreatitis")) & "' "
					strSQL = strSQL & ", AnastomLeak = '" &Cstr(Request.Form("txtAnastomLeak")) & "' "
					strSQL = strSQL & ", Abscess = '" &Cstr(Request.Form("txtAbscess")) & "' "
					strSQL = strSQL & ", PComplications = '" &Cstr(Request.Form("txtPComplications")) & "' "
					If Len(Request.Form("txtDateDialysisResumed"))=0 Then
						strSQL = strSQL & ", DateDialysisResumed = Null"
					Else
						strSQL = strSQL & ", DateDialysisResumed = '"& Cstr(Request.Form("txtDateDialysisResumed"))&"'"
					End If
					strSQL = strSQL & ", PRejectionEpisode = '" &Cstr(Request.Form("txtPRejectionEpisode")) & "' "
					strSQL = strSQL & ", CMVIgG = '" &Cstr(Request.Form("txtCMVIgG")) & "' "
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", HIVScreening = '" &Cstr(Request.Form("txtHIVScreening")) & "' "
					strSQL = strSQL & ", HIVNAT = '" &Cstr(Request.Form("txtHIVNAT")) & "' "
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "' "
					strSQL = strSQL & ", HBVDNA = '" &Cstr(Request.Form("txtHBVDNA")) & "' "
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "' "
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "' "
					strSQL = strSQL & ", HCVNAT = '" &Cstr(Request.Form("txtHCVNAT")) & "' "


					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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

					'Set required variables
					adCmdText = 1




					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "
					strSQL = strSQL & ", Working = '" &Cstr(Request.Form("txtWorking")) & "'"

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

					Set objRS2 = objCmd2.Execute
		End If


					 Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From FUVisits Where VisitDate < '"&objRS2("VisitDate")&"' and PatientID="&Request.QueryString("ID")&"  order by VisitDate desc " , oConn, 1, 3

					If objRS1.EOF then

					    Set objRS3 = Server.CreateObject("ADODB.Recordset")
					    objRS3.Open "Select DischargeDate From InPatients Where AdmitDate < '"&objRS2("VisitDate")&"' and PatientID="&Request.QueryString("ID")&" and Reason= 'Transplant' order by AdmitDate desc " , oConn, 1, 3

					    If not objRS3.EOF then PreviousSeenDate = objRS3("DischargeDate")

					    'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing
					Else
					    PreviousSeenDate = objRS1("VisitDate")
					End If

					'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing



					%>


					 <%
                            'get creatinine result
                            'Find the last Labs date

					                    set objRS = Server.CreateObject("ADODB.Recordset")

                	                    maxlabsdate=""
                	                    maxOrigin = ""
                                        MRN = "U" & Replace(objRS2("HospitalNum"),"-","")


					                    objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&Request.QueryString("ID")&"  and LabDate<='"&objRS2("Visitdate")&"'  and  LabNum =7  " , oConn, 1, 3

		                    sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                    " WHERE i1.id = '" & MRN & "'" & _
		                    " AND i1.ent_id = i2.ent_id" & _
		                    " AND i2.id = l.pat_no" & _
		                    " AND l.result IS NOT NULL " & _
		                    " AND l.collect_dttm <= dateadd(d,2,'"&objRS2("VisitDate")&"')" & _
		                    " AND l.test_mcode ='CRE' "
			                    Set mindRS = conn_mind.Execute(sql)
		                   If not mindRS.EOF then maxcollectdate = mindRS("maxDt")
		                    Set mindRS1 = conn_mindh.Execute(sql)
		                    If not mindRS1.EOF then maxcollectdate1 = mindRS1("maxDt")



					                    If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		                      maxlabsdate = maxcollectdate
		                      maxOrigin = "UW"
		                    ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		                     maxlabsdate = maxcollectdate1
		                     maxOrigin = "H"
		                    Else
		                      maxlabsdate = objRS("maxlabdate")
		                      maxOrigin = "Ext"
		                    End If


					                    objRS.Close
					                    Set objRS = Nothing
					                    MindRS.Close
					                    Set MindRS = Nothing
					                    MindRS1.Close
					                    Set MindRS1 = Nothing

			                    labresult = ""

			     If CDate(maxlabsdate)="1/1/1900"  Then

                            maxlabsdate = ""

                Else

                        If maxOrigin = "UW" then
                            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                " WHERE i1.id = '" & MRN & "'" & _
		                " AND i1.ent_id = i2.ent_id" & _
		                " AND i2.id = l.pat_no" & _
		                " AND l.collect_dttm = '"&maxlabsdate&"'" & _
		                " AND l.test_mcode ='CRE' "
		                Set mindRS = conn_mind.Execute(sql)
		                If not mindRS.EOF then labresult = mindRS("result")
		                MindRS.Close
		                Set MindRS = Nothing

		                sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                " WHERE i1.id = '" & MRN & "'" & _
		                " AND i1.ent_id = i2.ent_id" & _
		                " AND i2.id = l.pat_no" & _
		                " AND l.collect_dttm = '"&maxlabsdate&"'" & _
		                " AND l.test_mcode ='BIL' "
		                Set mindRS = conn_mind.Execute(sql)
		                If not mindRS.EOF then labresultBil = mindRS("result")
		                MindRS.Close
		                Set MindRS = Nothing

                        Elseif maxOrigin = "H" then
                            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                " WHERE i1.id = '" & MRN & "'" & _
		                " AND i1.ent_id = i2.ent_id" & _
		                " AND i2.id = l.pat_no" & _
		                " AND l.collect_dttm = '"&maxlabsdate&"'" & _
		                " AND l.test_mcode ='CRE' "
		                Set mindRS1 = conn_mindh.Execute(sql)
		                If not mindRS1.EOF then labresult = mindRS1("result")
		                MindRS1.Close
		                Set MindRS1 = Nothing

		                sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                " WHERE i1.id = '" & MRN & "'" & _
		                " AND i1.ent_id = i2.ent_id" & _
		                " AND i2.id = l.pat_no" & _
		                " AND l.collect_dttm = '"&maxlabsdate&"'" & _
		                " AND l.test_mcode ='BIL' "
		                Set mindRS1 = conn_mindh.Execute(sql)
		                If not mindRS1.EOF then labresultBil = mindRS1("result")
		                MindRS1.Close
		                Set MindRS1 = Nothing

                        elseif maxOrigin = "Ext" then
                            set objRS3 = Server.CreateObject("ADODB.Recordset")
		                    objRS3.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			                If not objRS3.EOF then labresult = objRS3("LabValue")
			                objRS3.Close
			                Set objRS3 = Nothing

			                set objRS3 = Server.CreateObject("ADODB.Recordset")
		                    objRS3.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			                If not objRS3.EOF then labresultBil = objRS3("LabValue")
			                objRS3.Close
			                Set objRS3 = Nothing

                        End If

                End If



                     %>

                    <font size=+1><b>UNET TIEDI - <%=objRS2("Program")%> Transplant Recipient Post <%=objRS2("VisitType")%></b></font>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="2" width="100%">
					<tr><td colspan="3" bgcolor=#7C9DA1 ><font color=white><b>Provider Information</b></td>
					<tr><td colspan=2><hr></td></tr>
					</tr>
					<tr><form action="providerStatus.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
						<td  ><font color=purple><b>Physician name:</td>
							 <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select * from Attendings INNER JOIN Physicians ON Attendings.UPIN = Physicians.UPIN where PhysicianID= '"&objRS2("PhysicianID")&"'  and  Attendings.Inactive=0 ORDER BY Name", Oconn, 1, 3
								%>
						<td >
						<%if not objRS4.EOF then  %>
						<%=objRS4("FullName")%> - NPI: <%=objRS4("NPI")%></td>
						<%end if %>
						</tr>
						<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>

					<tr>
							<td width="35%" ><font color=purple><b>Follow-up Care Provided By:</td>
							<td width="65%"> <%=objRS2("Center")%></td>
					</tr>

				    </table>

				<Table border=0 cellpadding="0" cellspacing="2" width="100%">

					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Patient Status</b></td>
					</tr>
					<tr><td colspan=2><hr></td></tr>
					<tr>
							<td><font color=purple><b>Date Last seen:</td>
						    <td><%=objRS2("VisitDate")%>
							&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp<font color=purple><b>Death Date: </font></b><%=objRS2("DeathDate")%></td>
						</tr>
						<tr>
						<td><font color=purple><b>Patient Status:</td>
						<td><% If  objRS2("DeathDate")< objRS2("VisitDate") Then %>
						Dead
						<%else %>
						Living
						<%end if %>

						</td>
						</tr>

						<tr>
							<td ><font color=purple><b>Primary Cause of Death</td>

							<td colspan="2" > <%=objRS2("CauseDeath")&": "&objRS2("DeathSpec")%></td>

						</tr>

						<%if strVisitType = "under5yrs" then

						  Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Area = 'Admission/Transfer'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3

					       Set objRS3 = Server.CreateObject("ADODB.Recordset")
					       objRS3.Open "Select * From InPatients Where AdmitDate < '"&objRS2("VisitDate")&"' and AdmitDate >=  '"&PreviousSeenDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3


						%>
						<tr><td colspan=2><hr></td></tr>
						<tr><td colspan=2 ><font color=purple><b>Has the patient been hospitalized since the last patient status date:</font></b>

							<%If not objRS1.EOF or  not objRS3.EOF then %>
							Yes
							<%else %>
							No
							<%end If %>
							</td>

						</tr>
						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							objRS3.Close
							Set objRS3 = Nothing%>
						<tr><td colspan=2><hr></td></tr>
						<tr>
						    <td ><font color=purple><b>Functional Status:</td>
						    <td><%=objRS2("FunctionStatus")%></td>
						</tr>
						<tr><td colspan=2><hr></td></tr>
						<tr><td ><font color=purple><b>Working for Income:</td>
							<td> <%=objRS2("Working")%></td>
                        </tr>
                        <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "SELECT Type FROM Insurance WHERE PatientID = "&Request.QueryString("ID")&" AND OrderNum = 1 AND Inactive = 0 ORDER BY InsID desc", oConn, 1, 3
								%>

						<tr>
                            <td><font color=purple><b>Primary Insurance at Follow-up:</td>
							<td><%if not objRS1.EOF then response.write objRS1("Type")%></td>
						</tr>
						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


				<%end if %>
				</table>
				<Table border=0 cellpadding="0" cellspacing="2" width="100%">

					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Clinical Information</b></td>
					</tr>
					<tr><td colspan=2><hr></td></tr>

		<%if objRS2("Program") = "Liver" then %>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"'  and Type = 'Liver graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr>
							<td ><font color=purple><b>Liver Graft Status:</td>
							<td >
							<%if objRS2("DeathDate")< objRS2("VisitDate") then%>
							Failed
							<%elseif not objRS1.EOF then%>
							    <%if objRS1("EventDate")< objRS2("VisitDate") then %>
							    
							    <%else %>
							    Functionning
							    <%end if %>
							<%else %>
							Functionning
							<%end if %>
							</td>
					</tr>


					<tr>
							<td ><font color=purple><b>If Failed, Date of Failure:</td>
							<td> </td>
					</tr>
					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Liver graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

						<tr>
							<td colspan="2"><font color=purple><b>Contributory causes of graft failure: </font></b> <%if not objRS1.EOF then response.write  objRS1("Treatment")&" "&objRS1("OtherTreatment")%></td>

						</tr>

					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

                       <tr><td colspan=2><hr></td></tr>



					<%if strVisitType = "under5yrs" then%>
					<tr><td colspan="2"><b>Most Recent Lab Data:</td>
					</tr>
			    	<tr>
					    <td><font color=purple><b>Lab Date:</td>
						        <td><%=maxlabsdate%></td>
				    </tr>
						  <tr><td><font color=purple><b>Total Bilirubin:</td>
                             <td ><%=Left(labresultBil,4)%> mg/dl</td>
                        </tr>

                             <tr><td><font color=purple><b>Serum Creatinine:</td>
                             <td ><%=Left(labresult,4)%> mg/dl</td>
                        </tr>



                       <%end if %>
                       <%if strVisitType = "" then%>
					        <tr><td ><font color=purple><b>Most Recent Serum Creatinine:</td>
					         <td ><%=Left(labresult,4)%> mg/dl</td>
					        </tr>
					    <%end if %>
                        <tr><td colspan=2><hr></td></tr>
                        <%if strVisitType = "under5yrs" then%>

                        <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Diabetes onset'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr><td ><font color=purple><b>New diabetes onset between last follow-up to the current follow-up:</td>
					    <td ><%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
					     </td>
					</tr>
					<tr>
					    <td ><font color=purple><b>Insulin dependent:</td>
						<td >
						    <%if not objRS1.EOF then %>
					            <%if objRS1("Treatment")="Insulin" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
						</td>
					</tr>

						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Liver Rejectin acute'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr>
				    	<td ><font color=purple><b>Any acute Liver rejection episodes during follow-up period:</td>
						<td><%if not objRS1.EOF then response.write "Yes" else response.write "No"%></td>
					</tr>
					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>
					<%end if %>

		<%elseif objRS2("Program") = "Intestine" then %>

		                 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Intestine graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

					<tr>
							<td ><font color=purple><b>Graft Status:</td>
							<td >
							<%if objRS2("DeathDate")< objRS2("VisitDate") then%>
							Failed
							<%elseif not objRS1.EOF then%>
							    <%if objRS1("EventDate")< objRS2("VisitDate") then %>
							    
							    <%else %>
							    Functionning
							    <%end if %>
							<%else %>
							Functionning
							<%end if %>
							</td>
					</tr>

					<tr>
							<td ><font color=purple><b>If Failed, Date of Failure:</td>
							<td></td>
					</tr>
					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Intestine graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

						<tr>
							<td colspan="2"><font color=purple><b>Contributory causes of graft failure: </font></b> <%if not objRS1.EOF then response.write  objRS1("Treatment")&" "&objRS1("OtherTreatment")%></td>

						</tr>

					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

                       <tr><td colspan=2><hr></td></tr>


                        <%if strVisitType = "under5yrs" then%>
					 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Diabetes onset'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr><td ><font color=purple><b>New diabetes onset between last follow-up to the current follow-up:</td>
					    <td ><%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
					     </td>
					</tr>
					<tr>
					    <td ><font color=purple><b>Insulin dependent:</td>
						<td >
						    <%if not objRS1.EOF then %>
					            <%if objRS1("Treatment")="Insulin" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
						</td>
					</tr>

						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>
					<%end if %>



					        <tr>
					    <td><font color=purple><b>Most Recent Lab Date:</td>
						        <td><%=maxlabsdate%></td>
				    </tr>
				    <tr><td ><font color=purple><b>Serum Creatinine:</td>
					         <td ><%=Left(labresult,4) %> mg/dl</td>
					        </tr>
					        <tr><td colspan=2><hr></td></tr>
					 <%if strVisitType = "under5yrs" then%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Intestine Rejectin acute'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr>
				    	<td ><font color=purple><b>Any acute rejection episodes during follow-up period:</td>
						<td><%if not objRS1.EOF then response.write "Yes" else response.write "No"%></td>
					</tr>
					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					<tr><td colspan=2><hr></td></tr>

					<%end if %>


		<%else %>

		        <%if strVisitType = "under5yrs" and objRS2("Program") = "Kidney" then%>

		             <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Diabetes onset'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr><td ><font color=purple><b>New diabetes onset between last follow-up to the current follow-up:</td>
					    <td ><%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
					     </td>
					</tr>
					<tr>
					    <td ><font color=purple><b>Insulin dependent:</td>
						<td >
						    <%if not objRS1.EOF then %>
					            <%if objRS1("Treatment")="Insulin" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
						</td>
					</tr>

						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>

				<%end if %>

				    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Kidney graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
		            <tr>
							<td ><font color=purple><b>Kidney Graft Status:</td>
							<td >
							<%if objRS2("DeathDate")< objRS2("VisitDate") then%>
							Failed
							<%elseif not objRS1.EOF then%>
							    <%if objRS1("EventDate")< objRS2("VisitDate") then %>
							    Failed
							    <%else %>
							    Functionning
							    <%end if %>
							<%else %>
							Functionning
							<%end if %>
							</td>
					</tr>

					<tr><td ><font color=purple><b>If Functioning, Most Recent Serum Creatinine:</td>

					    <td ><%=Left(labresult,4) %> mg/dl</td>
					</tr>

					<tr>
							<td ><font color=purple><b>If Failed, Date of Failure:</td>
							<td><%if not objRS1.EOF then response.write objRS1("EventDate")%></td>
					</tr>

					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Kidney graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

						<tr>
							<td colspan="2"><font color=purple><b>Primary causes of graft failure: </font></b> <%if not objRS1.EOF then response.write  objRS1("Treatment")&" "&objRS1("OtherTreatment")%></td>

						</tr>

					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

                       <tr><td colspan=2><hr></td></tr>

              <%if strVisitType = "under5yrs" then%>
                      <tr>

                      <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Type = 'Acute dialysis' or Type = 'Chronic dialysis')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

							<td><font color=purple><b>Dialysis since last follow-up</td>
							<td ><%if not objRS1.EOF then response.write objRS1("Type") else response.write  "No"%></td>

						</tr>
						<tr>
						   <td><font color=purple><b>Date Maintenance Dialysis Resumed:</td>
						   <td><font color=purple><b><%if not objRS1.EOF then response.write objRS1("EventDate")%></td>
						</tr>
						<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						 <tr><td colspan=2><hr></td></tr>
			<%end if %>

             <%if  objRS2("Program") = "Kidney&Pancreas" or  objRS2("Program") = "Pancreas"  then%>
                            <tr>

                            <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					       objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Pancreas graft loss'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
				        	 %>
							<td ><font color=purple><b>Pancreas Graft Status:</td>
							<td >
							<%if objRS2("DeathDate")< objRS2("VisitDate") then%>
							Failed
							<%elseif not objRS1.EOF then%>
							    <%if objRS1("EventDate")< objRS2("VisitDate") then %>
							    Failed
							    <%else %>
							    Functionning
							    <%end if %>
							<%else %>
							Functionning
							<%end if %>
							</td>
					        </tr>

				        	<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Diabetes onset'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

					 <%if strVisitType = "under5yrs" then%>


					<tr><td ><font color=purple><b>Method of blood sugar control:</td>
					    <td ><%if not objRS1.EOF then response.write objRS1("Treatment") %></td>
					</tr>
					<tr>
						    <td ><font color=purple><b>Date insulin/medication resumed:</td>
							<td ><%if not objRS1.EOF then response.write objRS1("EventDate") %></td>
					</tr>





					 <%end if %>



					<tr>
							<td ><font color=purple><b>If Failed, Date of Failure:</td>
							<td><%if not objRS1.EOF then response.write objRS1("EventDate")%></td>

						<tr>
							<td colspan="2"><font color=purple><b>Contributory causes of graft failure: </font></b> <%if not objRS1.EOF then response.write  objRS1("Treatment")&" "&objRS1("OtherTreatment")%></td>

						</tr>
							</tr>
					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
                       <tr><td colspan=2><hr></td></tr>

                        <%if strVisitType = "under5yrs" then%>

                         <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Enteric drainage'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
                        <tr>
						    <td ><font color=purple><b>Conversion from Bladder to Enteric Drainage Performed:</td>
							<td>
							 <%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
							</td>
						</tr>
						<tr>
							<td><font color=purple><b>If Yes, Enteric Drain Date:</td>
							<td><%if not objRS1.EOF then response.write objRS1("EventDate")%></td>
                        </tr>

                        <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


                        <tr><td colspan=2><hr></td></tr>

                         <tr><td colspan=2>Pancreas Transplant Complications (not leading to graft failure):</td></tr>

                          <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and Type = 'Pancreatitis'  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
                         <tr><td><font color=purple><b>Pancreatitis:</td>
                            <td >
                            <%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
					        </td>
                        </tr>

                        	<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

							<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Type = 'Anastomosis bowel leak' or Type = 'Anastomosis bladder leak')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
                        <tr><td><font color=purple><b>Anastomotic Leak:</td>
                            <td >
                            <%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
                            </td>
                        </tr>
                       <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

                        <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Type = '%Abscess%' or Type = 'Wound infection%' or Treatment='Infection')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
                        <tr><td><font color=purple><b>Abscess or Local Infection:</td>
                            <td >
                            <%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
                            </td>
                        </tr>
                         <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>


                         <tr><td colspan=2><hr></td></tr>

                        <%end if %>

                       <%end if %>

                 <%if strVisitType = "under5yrs" then%>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Type = 'Kidney Rejection hyperacute' or Type = 'Kidney Rejection acute')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					<tr>
				    	<td ><font color=purple><b>Any acute Kidney rejection episodes during follow-up period:</td>
						<td>

						<%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
					        </td>
					</tr>
					 <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>

					 <%if  objRS2("Program") = "Kidney&Pancreas" or  objRS2("Program") = "Pancreas"  then%>
					 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Type = 'Pancreas Rejection acute')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>
					 <tr>
				    	<td ><font color=purple><b>Any acute Pancreas rejection episodes during follow-up period:</td>
						<td>
						<%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
						</td>
					</tr>
					 <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<tr><td colspan=2><hr></td></tr>
					 <%end if %>

					<tr><td colspan=2><font color=purple><b>Viral Detection:</td></tr>
					 <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					      objRS1.Open "Select CMVAb, CMVIgG, CMVIgM From IDClinical Where PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

					<%if objRS1("CMVAb")="Negative" then  %>
					<tr><td  bgcolor="#dbdbdb">CMV IgG</td>
						<td>Negative</td>
					</tr>
					<tr><td bgcolor="#dbdbdb">CMV IgM</td>
						<td>Negative</td>
					</tr>

					<%elseif objRS1("CMVAb")="Positive" then  %>
					<tr><td  bgcolor="#dbdbdb">CMV IgG</td>
						<td>Positive</td>
					</tr>
					<tr><td bgcolor="#dbdbdb">CMV IgM</td>
						<td>Negative</td>
					</tr>
					<%else %>
					<tr><td  bgcolor="#dbdbdb">CMV IgG</td>
						<td>Not done</td>
					</tr>
					<tr><td bgcolor="#dbdbdb">CMV IgM</td>
						<td>Not done</td>
					</tr>
					<%End If %>


					<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					<tr><td colspan=2><hr></td></tr>
					<%end if %>


		<%end if %>

		        <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Events Where EventDate < '"&objRS2("VisitDate")&"' and EventDate >= '"&PreviousSeenDate&"' and (Area = 'Cancer')  and PatientID="&Request.QueryString("ID")&"   " , oConn, 1, 3
					 %>

					<tr>
							<td ><font color=purple><b>Post Transplant Malignancies</td>
							<td >
							<%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
							</td>
					</tr>
					<%if not objRS1.EOF then %>
					<tr>
					    <td></td>
					    <td>
					        <table>
					        <tr>
						    <td ><font color=purple><b>Donor Related:</td>
							<td >
							<%if not objRS1.EOF then %>
					            <%if  objRS1("Type")="Donor related" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>

							</td>
						</tr>
						<tr>
						    <td><font color=purple><b>Recurrence of pre-tx tumor:</td>
							<td>
							<%if not objRS1.EOF then %>
					            <%if  objRS1("Type")="Recurrence of pre-tx tumor" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
							</td>
						</tr>
						<tr>
						    <td><font color=purple><b>De Novo solid tumor:</td>
							<td>
							<%if not objRS1.EOF then %>
					            <%if  objRS1("Type")="De Novo solid tumor" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
							</td>
						</tr>
						<tr>
						    <td ><font color=purple><b>De Novo lymphoproliferative disease and lymphoma:</td>
							<td>
							<%if not objRS1.EOF then %>
					            <%if  objRS1("Type")="Lymphoma" then response.write "Yes" else response.write "No"%>
					        <%else %>
					        No
					        <%end if %>
							</td>
						</tr>
					<%end If %>
					        </table>

					 <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>

					    </td>
					</tr>
					<tr><td colspan=2><hr></td></tr>
				<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "SELECT * FROM immunosup WHERE Induction = '0' and PatientID = "&Request.QueryString("ID")&" and StartDate <= '"&objRS2("VisitDate")&"' and  (StopDate is Null or StopDate > '"&PreviousSeenDate&"' ) ORDER BY Immuno,StartDate", oConn, 1, 3
					%>

					<%if objRS2("VisitType") = "1 year followup" then%>
					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Immunosuppressive Information</b></td>
					</tr>
					<tr><td colspan=2><hr></td></tr>
					<tr>
					    <td ><font color=purple><b>Were any medications given during the follow-up period for maintenance:</td>
						<td >
						<%if not objRS1.EOF then %>
					        Yes
					        <%else %>
					        No
					        <%end if %>
							</td>

					</tr>
					<%end if %>

				<%if objRS2("VisitType") = "1 year followup" then%>
				<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Immunosuppressive Information</b></td>
					</tr>
					<tr><td colspan=2><hr></td></tr>
                <tr valign=top>
                    <td colspan="2">
                        <table width=100% border=1 cellpadding=1 cellspacing=0 style='font:10pt Arial'>
                                <tr>
                                    <td><font color=purple><b>Start Date</td>
                                    <td><font color=purple><b>Stop Date</td>
                                    <td><font color=purple><b>Medication</td>
                                    <td><font color=purple><b>Maint</td>
                                    <td><font color=purple><b>AR</td>
                                </tr>
                                 <%
								Do While Not objRS1.EOF%>

                                <tr valign=center>
                                    <td><%=objRS1("StartDate")%></td>
                                    <td><%=objRS1("StopDate")%></td>
                                    <td><%=objRS1("Immuno")%></td>
                                    <td>True</td>
                                    <td><%=objRS1("AR")%></td>
                                 </tr>
				                <%  objRS1.MoveNext
							        Loop

							       %>
							    </table>
			            </td>
			            </tr>
				</Table>

				<%end if

				 'Close and dereference database objects
							        objRS1.Close
							        Set objRS1 = Nothing
				%>
				<hr color="#191995">

				<%'Verify user access rights
					'Dim UserRS
					'Dim FullAccess
					'Set UserRS=Server.CreateObject("ADODB.recordset")
					'Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					'FullAccess= UserRS("FullAccess")
					'UserRS.Close
					'Set UserRS=Nothing

					'If FullAccess then%>



					<%'End If%>

					<br>


			<%


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

        conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


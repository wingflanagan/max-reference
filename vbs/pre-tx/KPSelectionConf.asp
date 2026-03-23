<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">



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

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim rs
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRSMD
					Dim objRSSW
					Dim objRSDiet
					Dim objRSTx
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim strSQL4
					Dim myMail
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim objRSOtherTx
					Dim adCmdText
					Dim blnCriticalError
					Dim objRSEmploy
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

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


					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")

					%>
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



				<%

				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qCommittee"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					'Set required variables
					adCmdText = 1


                    'Add a communication from the nurse writing the comments on the page
					if Request.Form("txtCommCommentsSent")=1 then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'Discussed in Selection Conference on "&objRS("Committee")&": "& Cstr(newstr(Request.Form("txtCommComments"))) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If


					objRS3.Close
					Set objRS3 = Nothing

					End if




					'Start building the SQL string to update insurance table
					strSQL = "UPDATE CommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtCommittee"))=0 Then
						strSQL = strSQL & ", Committee = Null"
					Else
						strSQL = strSQL & ", Committee = '"
						strSQL = strSQL & Cstr(Request.Form("txtCommittee")) & "'"
					End If

					strSQL = strSQL & ", Decision = '"& Cstr(newstr(Request.Form("txtDecision"))) & "'"
                    if Request.Form("txtCommCommentsSent")=1 then
                    strSQL = strSQL & ", CommCommentsSent = 1 "
                    End if
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"))) & "'"

					If Len(Request.Form("txtMD1"))=0 Then
						strSQL = strSQL & ", MD1ID = Null"
					Else
						strSQL = strSQL & ", MD1ID = " &Cstr(Request.Form("txtMD1")) & " "
					End If
					If Len(Request.Form("txtMD2"))=0 Then
						strSQL = strSQL & ", MD2ID = Null"
					Else
						strSQL = strSQL & ", MD2ID = " &Cstr(Request.Form("txtMD2")) & " "
					End If
					If Len(Request.Form("txtMD3"))=0 Then
						strSQL = strSQL & ", MD3ID = Null"
					Else
						strSQL = strSQL & ", MD3ID = " &Cstr(Request.Form("txtMD3")) & " "
					End If
					If Len(Request.Form("txtMD4"))=0 Then
						strSQL = strSQL & ", MD4ID = Null"
					Else
						strSQL = strSQL & ", MD4ID = " &Cstr(Request.Form("txtMD4")) & " "
					End If
					If Len(Request.Form("txtMD5"))=0 Then
						strSQL = strSQL & ", MD5ID = Null"
					Else
						strSQL = strSQL & ", MD5ID = " &Cstr(Request.Form("txtMD5")) & " "
					End If
					If Len(Request.Form("txtMD6"))=0 Then
						strSQL = strSQL & ", MD6ID = Null"
					Else
						strSQL = strSQL & ", MD6ID = " &Cstr(Request.Form("txtMD6")) & " "
					End If
					If Len(Request.Form("txtMD7"))=0 Then
						strSQL = strSQL & ", MD7ID = Null"
					Else
						strSQL = strSQL & ", MD7ID = " &Cstr(Request.Form("txtMD7")) & " "
					End If
					If Len(Request.Form("txtMD8"))=0 Then
						strSQL = strSQL & ", MD8ID = Null"
					Else
						strSQL = strSQL & ", MD8ID = " &Cstr(Request.Form("txtMD8")) & " "
					End If

					strSQL = strSQL & ", OtherMD1 = '"& Cstr(Request.Form("txtOtherMD1")) & "'"
					strSQL = strSQL & ", OtherMD2 = '"& Cstr(Request.Form("txtOtherMD2")) & "'"
					strSQL = strSQL & ", OtherMD3 = '"& Cstr(Request.Form("txtOtherMD3")) & "'"
					strSQL = strSQL & ", OtherMD4 = '"& Cstr(Request.Form("txtOtherMD4")) & "'"
					If Len(Request.Form("txtSW1"))=0 Then
						strSQL = strSQL & ", SW1ID = Null"
					Else
						strSQL = strSQL & ", SW1ID = " &Cstr(Request.Form("txtSW1")) & " "
					End If
					If Len(Request.Form("txtSW2"))=0 Then
						strSQL = strSQL & ", SW2ID = Null"
					Else
						strSQL = strSQL & ", SW2ID = " &Cstr(Request.Form("txtSW2")) & " "
					End If
					If Len(Request.Form("txtSW3"))=0 Then
						strSQL = strSQL & ", SW3ID = Null"
					Else
						strSQL = strSQL & ", SW3ID = " &Cstr(Request.Form("txtSW3")) & " "
					End If
					If Len(Request.Form("txtSW4"))=0 Then
						strSQL = strSQL & ", SW4ID = Null"
					Else
						strSQL = strSQL & ", SW4ID = " &Cstr(Request.Form("txtSW4")) & " "
					End If
					If Len(Request.Form("txtDiet1"))=0 Then
						strSQL = strSQL & ", Diet1ID = Null"
					Else
						strSQL = strSQL & ", Diet1ID = " &Cstr(Request.Form("txtDiet1")) & " "
					End If
					If Len(Request.Form("txtDiet2"))=0 Then
						strSQL = strSQL & ", Diet2ID = Null"
					Else
						strSQL = strSQL & ", Diet2ID = " &Cstr(Request.Form("txtDiet2")) & " "
					End If
					If Len(Request.Form("txtDiet3"))=0 Then
						strSQL = strSQL & ", Diet3ID = Null"
					Else
						strSQL = strSQL & ", Diet3ID = " &Cstr(Request.Form("txtDiet3")) & " "
					End If
					If Len(Request.Form("txtDiet4"))=0 Then
						strSQL = strSQL & ", Diet4ID = Null"
					Else
						strSQL = strSQL & ", Diet4ID = " &Cstr(Request.Form("txtDiet4")) & " "
					End If
					If Len(Request.Form("txtTxCoord1"))=0 Then
						strSQL = strSQL & ", TxCoord1ID = Null"
					Else
						strSQL = strSQL & ", TxCoord1ID = " &Cstr(Request.Form("txtTxCoord1")) & " "
					End If
					If Len(Request.Form("txtTxCoord2"))=0 Then
						strSQL = strSQL & ", TxCoord2ID = Null"
					Else
						strSQL = strSQL & ", TxCoord2ID = " &Cstr(Request.Form("txtTxCoord2")) & " "
					End If
					If Len(Request.Form("txtTxCoord3"))=0 Then
						strSQL = strSQL & ", TxCoord3ID = Null"
					Else
						strSQL = strSQL & ", TxCoord3ID = " &Cstr(Request.Form("txtTxCoord3")) & " "
					End If
					If Len(Request.Form("txtTxCoord4"))=0 Then
						strSQL = strSQL & ", TxCoord4ID = Null"
					Else
						strSQL = strSQL & ", TxCoord4ID = " &Cstr(Request.Form("txtTxCoord4")) & " "
					End If
					If Len(Request.Form("txtTxTeam1"))=0 Then
						strSQL = strSQL & ", TxTeam1ID = Null"
					Else
						strSQL = strSQL & ", TxTeam1ID = " &Cstr(Request.Form("txtTxTeam1")) & " "
					End If
					If Len(Request.Form("txtTxTeam2"))=0 Then
						strSQL = strSQL & ", TxTeam2ID = Null"
					Else
						strSQL = strSQL & ", TxTeam2ID = " &Cstr(Request.Form("txtTxTeam2")) & " "
					End If
					If Len(Request.Form("txtTxTeam3"))=0 Then
						strSQL = strSQL & ", TxTeam3ID = Null"
					Else
						strSQL = strSQL & ", TxTeam3ID = " &Cstr(Request.Form("txtTxTeam3")) & " "
					End If
					If Len(Request.Form("txtTxTeam4"))=0 Then
						strSQL = strSQL & ", TxTeam4ID = Null"
					Else
						strSQL = strSQL & ", TxTeam4ID = " &Cstr(Request.Form("txtTxTeam4")) & " "
					End If
					If Len(Request.Form("txtTxTeam5"))=0 Then
						strSQL = strSQL & ", TxTeam5ID = Null"
					Else
						strSQL = strSQL & ", TxTeam5ID = " &Cstr(Request.Form("txtTxTeam5")) & " "
					End If
					If Len(Request.Form("txtTxTeam6"))=0 Then
						strSQL = strSQL & ", TxTeam6ID = Null"
					Else
						strSQL = strSQL & ", TxTeam6ID = " &Cstr(Request.Form("txtTxTeam6")) & " "
					End If
					If Len(Request.Form("txtTxTeam7"))=0 Then
						strSQL = strSQL & ", TxTeam7ID = Null"
					Else
						strSQL = strSQL & ", TxTeam7ID = " &Cstr(Request.Form("txtTxTeam7")) & " "
					End If
					If Len(Request.Form("txtTxTeam8"))=0 Then
						strSQL = strSQL & ", TxTeam8ID = Null"
					Else
						strSQL = strSQL & ", TxTeam8ID = " &Cstr(Request.Form("txtTxTeam8")) & " "
					End If

					If Request.Form("txtIndKStage4") = 1 Then
					strSQL = strSQL & ", IndKStage4 = 1 "
					Else
					strSQL = strSQL & ", IndKStage4 = 0 "
					End If

					If Request.Form("txtIndOrganFailure") = 1 Then
					strSQL = strSQL & ", IndOrganFailure = 1 "
					Else
					strSQL = strSQL & ", IndOrganFailure = 0 "
					End If

					If Request.Form("txtIndType1DM") = 1 Then
					strSQL = strSQL & ", IndType1DM = 1 "
					Else
					strSQL = strSQL & ", IndType1DM = 0 "
					End If

					If Request.Form("txtIndType2DM") = 1 Then
					strSQL = strSQL & ", IndType2DM = 1 "
					Else
					strSQL = strSQL & ", IndType2DM = 0 "
					End If

					If Request.Form("txtReasonPulmonary") = 1 or Request.Form("txtPReasonPulmonary") = 1  Then
					strSQL = strSQL & ", ReasonPulmonary = 1 "
					Else
					strSQL = strSQL & ", ReasonPulmonary = 0 "
					End If


					If Request.Form("txtReasonDrug") = 1 or  Request.Form("txtPReasonDrug") = 1 Then
					strSQL = strSQL & ", ReasonDrug = 1 "
					Else
					strSQL = strSQL & ", ReasonDrug = 0 "
					End If

					If Request.Form("txtReasonPsychSo") = 1 or Request.Form("txtPReasonPsychSo") = 1 Then
					strSQL = strSQL & ", ReasonPsychSo = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychSo = 0 "
					End If

					If Request.Form("txtReasonFin") = 1 or Request.Form("txtPReasonFin") = 1 Then
					strSQL = strSQL & ", ReasonFin = 1 "
					Else
					strSQL = strSQL & ", ReasonFin = 0 "
					End If
					If Request.Form("txtReasonSmoking") = 1 or Request.Form("txtPReasonSmoking") = 1  Then
					strSQL = strSQL & ", ReasonSmoking = 1 "
					Else
					strSQL = strSQL & ", ReasonSmoking = 0 "
					End If
					If Request.Form("txtReasonCancer") = 1 or Request.Form("txtPReasonCancer") = 1 Then
					strSQL = strSQL & ", ReasonCancer = 1 "
					Else
					strSQL = strSQL & ", ReasonCancer = 0 "
					End If
					If Request.Form("txtReasonCardiac") = 1 Then
					strSQL = strSQL & ", ReasonCardiac = 1 "
					Else
					strSQL = strSQL & ", ReasonCardiac = 0 "
					End If
					If Request.Form("txtReasonNonCompl") = 1 or Request.Form("txtPReasonNonCompl") = 1 Then
					strSQL = strSQL & ", ReasonNonCompl = 1 "
					Else
					strSQL = strSQL & ", ReasonNonCompl = 0 "
					End If
					If Request.Form("txtReasonPsychia") = 1 or Request.Form("txtPReasonPsychia") = 1 Then
					strSQL = strSQL & ", ReasonPsychia = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychia = 0 "
					End If

					If Request.Form("txtReasonNutrition") = 1 or Request.Form("txtPReasonNutrition") = 1 Then
					strSQL = strSQL & ", ReasonNutrition = 1 "
					Else
					strSQL = strSQL & ", ReasonNutrition = 0 "
					End If


					If Request.Form("txtReasonTreatInf") = 1 or Request.Form("txtPReasonTreatInf") = 1 Then
					strSQL = strSQL & ", ReasonTreatInf = 1 "
					Else
					strSQL = strSQL & ", ReasonTreatInf = 0 "
					End If

					If Request.Form("txtReasonInfection") = 1 or Request.Form("txtPReasonInfection") = 1 Then
					strSQL = strSQL & ", ReasonInfection = 1 "
					Else
					strSQL = strSQL & ", ReasonInfection = 0 "
					End If

					If Request.Form("txtReasonThrombosis") = 1 Then
					strSQL = strSQL & ", ReasonThrombosis = 1 "
					Else
					strSQL = strSQL & ", ReasonThrombosis = 0 "
					End If


					If Request.Form("txtReasonGastroparesis") = 1 Then
					strSQL = strSQL & ", ReasonGastroparesis = 1 "
					Else
					strSQL = strSQL & ", ReasonGastroparesis = 0 "
					End If

					If Request.Form("txtReasonHIV") = 1 or Request.Form("txtPReasonHIV") = 1 Then
					strSQL = strSQL & ", ReasonHIV = 1 "
					Else
					strSQL = strSQL & ", ReasonHIV = 0 "
					End If

					If Request.Form("txtReasonRefuseBlood") = 1 or Request.Form("txtPReasonRefuseBlood") = 1 Then
					strSQL = strSQL & ", ReasonRefuseBlood = 1 "
					Else
					strSQL = strSQL & ", ReasonRefuseBlood = 0 "
					End If

					If Request.Form("txtReasonNotRelocating") = 1 or Request.Form("txtPReasonNotRelocating") = 1 Then
					strSQL = strSQL & ", ReasonNotRelocating = 1 "
					Else
					strSQL = strSQL & ", ReasonNotRelocating = 0 "
					End If

					If Request.Form("txtReasonUlcers") = 1 Then
					strSQL = strSQL & ", ReasonUlcers = 1 "
					Else
					strSQL = strSQL & ", ReasonUlcers = 0 "
					End If

					If Request.Form("txtReasonObesity") = 1 Then
					strSQL = strSQL & ", ReasonObesity = 1 "
					Else
					strSQL = strSQL & ", ReasonObesity = 0 "
					End If


					If Request.Form("txtReasonMedsCompl") = 1 or Request.Form("txtPReasonMedsCompl") = 1 Then
					strSQL = strSQL & ", ReasonMedsCompl = 1 "
					Else
					strSQL = strSQL & ", ReasonMedsCompl = 0 "
					End If


					If Request.Form("txtReasonMobility") = 1 or Request.Form("txtPReasonMobility") = 1 Then
					strSQL = strSQL & ", ReasonMobility = 1 "
					Else
					strSQL = strSQL & ", ReasonMobility = 0 "
					End If


				    If Request.Form("txtReasonTreatSubst") = 1 or Request.Form("txtPReasonTreatSubst") = 1 Then
					strSQL = strSQL & ", ReasonTreatSubst = 1 "
					Else
					strSQL = strSQL & ", ReasonTreatSubst = 0 "
					End If

					If Request.Form("txtReasonInadequateSupport") = 1 or Request.Form("txtPReasonInadequateSupport") = 1 Then
					strSQL = strSQL & ", ReasonInadequateSupport = 1 "
					Else
					strSQL = strSQL & ", ReasonInadequateSupport = 0 "
					End If

					If Request.Form("txtReasonLupus") = 1 Then
					strSQL = strSQL & ", ReasonLupus = 1 "
					Else
					strSQL = strSQL & ", ReasonLupus = 0 "
					End If

					If Request.Form("txtReasonGraftFailureHx") = 1 Then
					strSQL = strSQL & ", ReasonGraftFailureHx = 1 "
					Else
					strSQL = strSQL & ", ReasonGraftFailureHx = 0 "
					End If

					If Request.Form("txtReasonPGraftFailureHx") = 1 Then
					strSQL = strSQL & ", ReasonPGraftFailureHx = 1 "
					Else
					strSQL = strSQL & ", ReasonPGraftFailureHx = 0 "
					End If

					If Request.Form("txtReasonGraftLoss") = 1 Then
					strSQL = strSQL & ", ReasonGraftLoss = 1 "
					Else
					strSQL = strSQL & ", ReasonGraftLoss = 0 "
					End If

					If Request.Form("txtReasonHeartDz") = 1 Then
					strSQL = strSQL & ", ReasonHeartDz = 1 "
					Else
					strSQL = strSQL & ", ReasonHeartDz = 0 "
					End If

					If Request.Form("txtReasonVesselDz") = 1 or Request.Form("txtPReasonVesselDz") = 1 Then
					strSQL = strSQL & ", ReasonVesselDz = 1 "
					Else
					strSQL = strSQL & ", ReasonVesselDz = 0 "
					End If

					If Request.Form("txtReasonAdvLDz") = 1 Then
					strSQL = strSQL & ", ReasonAdvLDz = 1 "
					Else
					strSQL = strSQL & ", ReasonAdvLDz = 0 "
					End If

					If Request.Form("txtReasonShortGut") = 1 or Request.Form("txtPReasonShortGut") = 1 Then
					strSQL = strSQL & ", ReasonShortGut = 1 "
					Else
					strSQL = strSQL & ", ReasonShortGut = 0 "
					End If

					If Request.Form("txtReasonAnatomie") = 1 or Request.Form("txtPReasonAnatomie") = 1  Then
					strSQL = strSQL & ", ReasonAnatomie = 1 "
					Else
					strSQL = strSQL & ", ReasonAnatomie = 0 "
					End If

					If Request.Form("txtReason3yrsGraftLoss") = 1 Then
					strSQL = strSQL & ", Reason3yrsGraftLoss = 1 "
					Else
					strSQL = strSQL & ", Reason3yrsGraftLoss = 0 "
					End If

					If Request.Form("txtReasonWeight") = 1 Then
					strSQL = strSQL & ", ReasonWeight = 1 "
					Else
					strSQL = strSQL & ", ReasonWeight = 0 "
					End If

					If Request.Form("txtReasonBMI30") = 1 Then
					strSQL = strSQL & ", ReasonBMI30 = 1 "
					Else
					strSQL = strSQL & ", ReasonBMI30 = 0 "
					End If

					If Request.Form("txtReasonOncology") = 1 or Request.Form("txtPReasonOncology") = 1 Then
					strSQL = strSQL & ", ReasonOncology = 1 "
					Else
					strSQL = strSQL & ", ReasonOncology = 0 "
					End If

					If Request.Form("txtReasonVascular") = 1 or Request.Form("txtPReasonVascular") = 1 Then
					strSQL = strSQL & ", ReasonVascular = 1 "
					Else
					strSQL = strSQL & ", ReasonVascular = 0 "
					End If

					If Request.Form("txtReasonDecompensation") = 1 or Request.Form("txtPReasonDecompensation") = 1 Then
					strSQL = strSQL & ", ReasonDecompensation = 1 "
					Else
					strSQL = strSQL & ", ReasonDecompensation = 0 "
					End If


					If Request.Form("txtReasonLifeExpect") = 1 or Request.Form("txtPReasonLifeExpect") = 1 Then
					strSQL = strSQL & ", ReasonLifeExpect = 1 "
					Else
					strSQL = strSQL & ", ReasonLifeExpect = 0 "
					End If

					If Request.Form("txtReasonAtheros") = 1 or Request.Form("txtPReasonAtheros") = 1 Then
					strSQL = strSQL & ", ReasonAtheros = 1 "
					Else
					strSQL = strSQL & ", ReasonAtheros = 0 "
					End If

					If Request.Form("txtIndPancreatectomy") = 1 Then
					strSQL = strSQL & ", IndPancreatectomy = 1 "
					Else
					strSQL = strSQL & ", IndPancreatectomy = 0 "
					End If

					If Request.Form("txtReasonAbdSurgery") = 1 or Request.Form("txtPReasonAbdSurgery") = 1 Then
					strSQL = strSQL & ", ReasonAbdSurgery = 1 "
					Else
					strSQL = strSQL & ", ReasonAbdSurgery = 0 "
					End If

                    strSQL = strSQL & ", OtherContraindications = '" &Cstr(newstr(Request.Form("txtOtherContraindications"))) & "'"


                    If Request.Form("txtPendingFinClearance") = 1 Then
					strSQL = strSQL & ", PendingFinClearance = 1 "
					Else
					strSQL = strSQL & ", PendingFinClearance = 0 "
					End If

					If Len(Request.Form("txtLetterSentDate"))>0 Then
						strSQL = strSQL & ", LetterSentDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtLetterSentDate")) & "'"
						strSQL = strSQL & ", LetterSentDateBy = '"
						strSQL = strSQL & Cstr(userRS("userName")) & "'"
					End If

					strSQL = strSQL & ", DenyOption = '" &Cstr(Request.Form("txtDenyOption")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing



					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", KPrimDx = '" &Cstr(Request.Form("txtKPrimDx")) & "'"
					strSQL = strSQL & ", KPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtKPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PPrimDx = '" &Cstr(Request.Form("txtPPrimDx")) & "'"
					strSQL = strSQL & ", PPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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





					'Start building the SQL string to insert regulation of selection committee letter
					If Len(Request.Form("txtLetterSentDate"))>0 Then
					     strInsert = "INSERT INTO max_adm.Regulations (PatientID, RegulType,Comment, RegulDate, DoneBy"
						strValues = "Values (" &CStr(Request.QueryString("ID")) &",'Selection Committee letter','" &CStr(Request.Form("txtDecision"))& " on "&CStr(Request.Form("txtCommittee"))& "','" &CStr(Request.Form("txtLetterSentDate"))& "', '"& Cstr(UserRS("UserName"))&"'  "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strInsert &") "& strValues &")"
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					End If




                    'If KP recipient has living donors and the patient status changed, notify Kami by email


                 If objRS2("PatientStatus")<> Request.Form("txtPatientStatus") and Request.Form("txtPatientStatus")="Cleared for Living Donor" then

				    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"


							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" changed status from "&objRS2("PatientStatus")&" to "&Request.Form("txtPatientStatus")

							myMail.To="kamis@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							myMail.Send


							set myMail=nothing


				    End If


				strSQL4 = "Select * from qLivingDonors Where PatientID =" &Request.QueryString("ID")&" and PatientStatus <> 'Withdrew' and PatientStatus <> 'Denied' and PatientStatus <> 'Post-donation'"
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, oConn, 1, 3

				Set rs = Oconn.Execute("SELECT * FROM max_adm.NKRList WHERE PatientID = '"&Request.QueryString("ID")&"' and StopDate is null ")


				    If not objRS4.EOF or not rs.EOF then



				    If objRS2("PatientStatus")<> Request.Form("txtPatientStatus") then

				    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"


							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" changed status from "&objRS2("PatientStatus")&" to "&Request.Form("txtPatientStatus")

							myMail.To="kamis@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							myMail.Send


							set myMail=nothing


				    End If

				    If objRS("Decision")<> Request.Form("txtDecision") then

				    'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"


							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&" has a new committee decision as "&Request.Form("txtDecision")

							myMail.To="kamis@u.washington.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							myMail.Send


							set myMail=nothing


				    End If


				End if

				objRS4.Close
				Set objRS4 = Nothing

				rs.Close
				Set rs = Nothing

				objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing



				If instr(objRS2("PatientStatus"), "Status 7")=0 and instr(objRS2("PatientStatus"), "Active")=0 and instr(objRS2("PatientStatus"), "Post")=0 and Len(Request.Form("txtDecision"))>0 then

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
                    If Request.Form("txtDecision")="Deferred-COVID Wait Time"  then
                    strSQL = strSQL & " PatientStatus = 'Deferred'"
                    elseIf Request.Form("txtDecision")="Approved-COVID Wait Time"  then
                    strSQL = strSQL & " PatientStatus = 'Approved'"
                    ElseIf Request.Form("txtDecision")="Surgeon Evaluation" or Request.Form("txtDecision")="Status Changed" or Request.Form("txtDecision")="Status Unchanged" or Request.Form("txtDecision")="Status Changed-Hold to Active" or Request.Form("txtDecision")="Status Unchanged-Active" or Request.Form("txtDecision")="Status Changed-Active to Hold" or Request.Form("txtDecision")="Status Unchanged-Hold"  then
					strSQL = strSQL & " PatientStatus = '" &Cstr(objRS2("PatientStatus")) & "'"
                    Else
                    strSQL = strSQL & " PatientStatus = '" &Cstr(Request.Form("txtDecision")) & "'"
                    End If

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

				Elseif objRS2("PatientStatus")="Post Liver Transplant" or objRS2("PatientStatus")="Post Kidney Transplant" or objRS2("PatientStatus")="Post KP Transplant" then

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string

					strSQL = strSQL & " PatientStatus = '" &objRS2("PatientStatus")&"/"&Cstr(Request.Form("txtDecision")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

				Else
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string

					strSQL = strSQL & " PatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"


					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

				End If


					'update additonal Studies table

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & " StudyDate = Null"
						Else
							strSQL = strSQL & " StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If


						If Request.Form("txtReviewed"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Reviewed = 1 "
						strSQL = strSQL & ", ReviewedBy = '"& Cstr(Date) & "' "
						End If

						If Request.Form("txtRequired"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Required = 1 "
						Else strSQL = strSQL & ", Required = 0 "
						End If

						If Request.Form("txtRoutine"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Routine = 1 "
						Else strSQL = strSQL & ", Routine = 0 "
						End If

						If Request.Form("txtHighlighted"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Highlighted = 1 "
						else
						strSQL = strSQL & ", Highlighted = 0 "
						End If

						If Request.Form("txtPhase2"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Phase2 = 1 "
						Else strSQL = strSQL & ", Phase2 = 0 "
						End If



						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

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


					If Len(Request.Form("txtNewStudy"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						If Len(Request.Form("txtNewDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOther"))&"' "


						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "



						strInsert = strInsert & ", MDReviews"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewMDReviews")))&"' "


						If Request.Form("txtNewReviewed")=1 Then
						strInsert = strInsert & ", Reviewed"
						strValues = strValues &", 1 "
						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '"& Cstr(Date) & "' "
						End If

						If Request.Form("txtNewRoutine")=1 Then
						strInsert = strInsert & ", Routine"
						strValues = strValues &", 1 "
						End If

						If Request.Form("txtNewPhase2")=1 Then
						strInsert = strInsert & ", Phase2"
						strValues = strValues &", 1 "
						End If

						If Request.Form("txtNewRequired")=1 Then
						strInsert = strInsert & ", Required"
						strValues = strValues &", 1 "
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

					objRS1.Close
					Set objRS1 = Nothing


				End If





					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3


					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from CommitteeConf where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from max_adm.BodyMeasure Where PatientID =" & Request.QueryString("ID")&" and MeasureDate<='" &objRS1("Committee")&"'  Order by MeasureDate DESC", Oconn, 1, 3

					%>
					<hr>
					<table border="0" cellpadding="0" cellspacing="0" width="60%" bgcolor="#dbdbdb" ID="Table1">
							<tr align="right">
								<td width="30%" align="left" ><Font color="#191995"  size=3><b>Age: <%=objRS2("PatientAge")%> years &nbsp&nbsp&nbsp&nbsp&nbsp Gender: <%=objRS2("Gender")%></b></Font>
								<br><br><Font color="#191995" size=3><b>Weight: <%=objRS("kgWeight")%>kg. &nbsp&nbsp&nbsp&nbsp&nbsp Height: <%=objRS("cmHeight")%>cm. &nbsp&nbsp&nbsp&nbsp&nbsp BMI: <%If len(objRS("BMI"))>0 then response.Write Round(objRS("BMI"),1)%></b>
								<br />
								<%if not objRS3.EOF then %>
								<br />
								<Table border=1 cellpadding="0" cellspacing="0" width="80%">
						        <tr>
									<td width="20%"><font face="Arial Black">Measurements</font></td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Height</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Weight</td>
									<td width="10%" bgcolor="#dbdbdb" align="Center">BMI</td>
									<td width="10%" bgcolor="#dbdbdb" align="Center">Waist Circum.</td>
									<td width="10%" bgcolor="#dbdbdb" align="Center">WC Percentile</td>
                                    <td width="20%" bgcolor="#dbdbdb" align="Center">Comment</td>
						        </tr>
						       <% Do While Not objRS3.EOF%>
						        <tr>
									        <td align="Center"><%=objRS3("MeasureDate")%></td>
									        <td align="Center"><%=objRS3("HeightCm")%><%If Len(objRS3("HeightCm"))>0 then response.write" cm"%>&nbsp</td>
									        <td align="Center"><%=objRS3("WeightKg")%><%If Len(objRS3("WeightKg"))>0 then response.write" kg"%>&nbsp</td>
									        <td align="Center"><%If objRS3("BMI")>0 Then response.write Round(objRS3("BMI"),1)%>&nbsp</td>
									        <td align="Center"><%=objRS3("WCCm")%><%If Len(objRS3("WCCm"))>0 then response.write" cm"%>&nbsp</td>
									        <td align="Center"><%=objRS3("WCPercentile")%>&nbsp</td>
									        <td align="Center"><%=objRS3("BMComment")%>&nbsp</td>

						        </tr>
						        <%objRS3.MoveNext
							        Loop
                                    %>
						                </Table>
								<%end if %>
								<br /><Font color="#191995"  size=3><b>Language: <%=objRS2("PrimLanguage")%> <% If objRS2("Interpreter")=True Then Response.Write  " Interpreter needed"%></b>
								</td>

								<td width="40%">
								<%
            					Set rs = oConn.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&Request.QueryString("ID")&" ORDER BY PicSeq desc")
            					If rs.EOF Then
                					Response.Write "<img src=../pictures/"&objRS2("HospitalNum")&".jpg border=0 width=300 height=200>"
                				Else
                				   	Response.Write "<img src=../patient/dispic.asp?ID="&Request.QueryString("ID")&"&PicSeq="&rs("PicSeq")&" border=0 width=300 height=200>"
                				End If
					  			rs.Close
					  			Set rs = Nothing
                				%>
								</td>
							</tr>
					</table>

                    <form action="KPSelectionConf.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
					<input type="hidden" name="Action" value="Update" ID="Hidden1">


                    <%objRS1.Close
					Set objRS1 = Nothing %>

						<p><Font color="#191995"  size=3><i>Medical Information</i></font>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="1" width="60%" ID="Table2">
						<tr>
								<td width="20%"></td>
								<td  width="80%"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb">Kidney Diagnosis</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from KDiagnosis order by KDx", Oconn, 1, 3
								%>
							<td ><select name=txtKPrimDx ID="Select2">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("KDxCode")&" - "& objRS1("KDx")%>" <% If objRS("KPrimDx")=objRS1("KDxCode")&" - "& objRS1("KDx") Then Response.Write "Selected"%>>
							<%=objRS1("KDxCode")&" - "& objRS1("KDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb">Specify:</td>
									<td ><input type=text name=txtKPrimDxSpecify maxlength=500 size=44 value="<%=objRS("KPrimDxSpecify")%>" ID="Text1"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb">Pancreas Diagnosis</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from PDiagnosis order by PDx", Oconn, 1, 3
								%>
							<td ><select name=txtPPrimDx ID="Select3">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("PDxCode")&" - "& objRS1("PDx")%>" <% If objRS("PPrimDx")=objRS1("PDxCode")&" - "& objRS1("PDx") Then Response.Write "Selected"%>>
							<%=objRS1("PDxCode")&" - "& objRS1("PDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>
									<td bgcolor="#dbdbdb" align="right">Specify:</td>
									<td ><input type=text name=txtPPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PPrimDxSpecify")%>" ID="Text2"></td>
						</tr>

						</Table>

					    <%If FullAccess then%>
								<p><input type=submit name=btnSubmit value="Save" ID="Submit4">
				        				<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset1">
				        	<%End If%>
				        <br />	<br />
						<table border=0 cellpadding="0" cellspacing="3" width="60%" ID="Table3">
					    <tr><td width="15%"></td>
					        <td></td>
					        <td></td>
					    </tr>
					    <%if Len(objRS("Diabetes"))>0 then %>
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><%if objRS("Diabetes")<>"No" then response.write "<font face='Arial Black'>" %>Diabetes</td>
							<td ><%=objRS("Diabetes")%></td>
							<td  ><%if len(objRS("AgeOnset"))>0 then response.write "Age of diabetes onset: "&objRS("AgeOnset")&" yrs"%></td>

					</tr>
					<%end if %>
					 <%if Len(objRS("DialysisType"))>0 then %>
					<tr>
							<td bgcolor="#dbdbdb"><%if objRS("DialysisType")<>"No Dialysis" then response.write "<font face='Arial Black'>" %>Dialysis</td>
							<td> <%=objRS("DialysisType")%>
							<%If len(objRS("DialysisComment"))>0 then response.write "<br />Comment: "&objRS("DialysisComment")%>
							</td>

							<td ><%if len(objRS("FirstDialysis"))>0 then response.write "Date first dialyzed: "&objRS("FirstDialysis")%></td>

					</tr>
                    <%end if %>
					</table>

					<table border=0 cellpadding="0" cellspacing="3" width="60%">
					<tr><td width="30%"></td>
					    <td width="70%"></td>
					</tr>
				        <%if Len(objRS("PepticUlcer"))>0 then %>
						<tr>
									<td bgcolor="#dbdbdb" width="30%"><%if objRS("PepticUlcer")="Yes, active within the last year" or objRS("PepticUlcer")="Yes, not active within the last year" then response.write "<font face='Arial Black'>" %>Peptic Ulcer Disease</td>
									<td width="70%"> <%=objRS("PepticUlcer")%></td>
								</tr>
						<%end if %>
						<%if len(objRS("AnginaCAD"))>0 then %>
								<tr>
									<td bgcolor="#dbdbdb" width="30%"><%if objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" or objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" then response.write "<font face='Arial Black'>" %>Angina/Coronary Artery Disease</td>
									<td> <%=objRS("AnginaCAD")%></td>
								</tr>
						<%end if %>
						<%if len(objRS("SysHypertension"))>0 then %>

						<tr>
							<td  bgcolor="#dbdbdb" width="30%"><%if objRS("SysHypertension")="Yes" then response.write "<font face='Arial Black'>" %>Drug Treated Systemic Hypertension</td>
							<td ><%=objRS("SysHypertension")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("CVD"))>0 then %>

						<tr>
							<td  bgcolor="#dbdbdb"><%if objRS("CVD")="Yes" then response.write "<font face='Arial Black'>" %>Symptomatic Cerebrovascular Disease</td>
							<td ><%=objRS("CVD")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("PVD"))>0 then %>

						<tr>
							<td bgcolor="#dbdbdb"><%if objRS("PVD")="Yes" then response.write "<font face='Arial Black'>" %>Symptomatic Peripheral Vascular Disease</td>
							<td > <%=objRS("PVD")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("COPD"))>0 then %>

						<tr>
							<td bgcolor="#dbdbdb"><%if objRS("COPD")="Yes" then response.write "<font face='Arial Black'>" %>Drug Treated COPD</td>
							<td><%=objRS("COPD")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("PE6months"))>0 then %>

						<tr>
							<td bgcolor="#dbdbdb"><%if objRS("PE6months")="Yes" then response.write "<font face='Arial Black'>" %>Pulmonary Embolism</td>
							<td > <%=objRS("PE6months")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("Malignancy"))>0 or Len(objRS("TypeMalignancy"))>0 then %>
						<tr>
						<td bgcolor="#dbdbdb" ><%if objRS("Malignancy")="Yes" then response.write "<font face='Arial Black'>" %>Malignancies</td>
						<td > <%=objRS("Malignancy")%>
						<%If len(objRS("TypeMalignancy"))>0 then response.write "<br>Type: "&objRS("TypeMalignancy")%>
						<%If len(objRS("TypeMalignancyDetail"))>0 then response.write "<br>Other: "&objRS("TypeMalignancyDetail")%>
						</td>

					</tr>
					<%end if %>
						<%if len(objRS("Pregnancies"))>0 then %>
					<tr>
							<td  bgcolor="#dbdbdb">Previous Pregnancies</td>
							<td > <%=objRS("Pregnancies")%></td>
						</tr>
						<%end if %>
					<%if len(objRS("Transfusions"))>0 or Len(objRS("NumberTransfu"))>0 then %>
						<tr>
							<td  bgcolor="#dbdbdb"><%if objRS("Transfusions")="Yes" then response.write "<font face='Arial Black'>" %>Transfusion</td>
							<td ><%=objRS("Transfusions")%>
							<br /><%=objRS("NumberTransfu")%>
							</td>
						</tr>
						<%end if %>
						<%if len(objRS("PrevAbdSurg"))>0 or Len(objRS("PrevAbdSurgDetail"))>0 then %>
						<tr>
							<td  bgcolor="#dbdbdb"><%if objRS("PrevAbdSurg")="Yes" then response.write "<font face='Arial Black'>" %>Previous Abdominal Surgery</td>
							<td ><%=objRS("PrevAbdSurg")%>
							<br /><%=objRS("PrevAbdSurgDetail")%>
							</td>
						</tr>
						<%end if %>

						<%if len(objRS("Allergies"))>0 then %>
						<tr>
						    <td  bgcolor="#dbdbdb">Allergies</td>
							<td ><%=objRS("Allergies")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("AlcoholHx"))>0 then %>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History</td>
							<td  ><%=objRS("AlcoholHx")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("DrugHx"))>0 then %>
						<tr>
							<td  bgcolor="#dbdbdb">Illicit Drug History</td>
							<td  ><%=objRS("DrugHx")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("Smoked"))>0 or Len(objRS("SmokingHx"))>0 then %>
						<tr>
							<td  bgcolor="#dbdbdb"><%if objRS("Smoked")="Yes" then response.write "<font face='Arial Black'>" %>Smoking History</td>
							<td><%=objRS("Smoked")%>
							<br /><%=objRS("SmokingHx")%></td>
						</tr>
						<%end if %>

						<%if len(objRS("OtherMedHx"))>0 then %>
						<tr>
						    <td  bgcolor="#dbdbdb">Other Medical History</td>
							<td><%=Replace(objRS("OtherMedHx"),vbCrLf,"<BR>")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("FamilyHxDetail"))>0 then %>
						<tr>
						    <td  bgcolor="#dbdbdb">Family History</td>
							<td><%=Replace(objRS("FamilyHxDetail"),vbCrLf,"<BR>")%></td>
						</tr>
						<%end if %>
						<%if len(objRS("SpecConsider"))>0 then %>
						<tr>
						    <td  bgcolor="#dbdbdb">Surgical Considerations</td>
							<td><%=Replace(objRS("SpecConsider"),vbCrLf,"<BR>")%></td>
						</tr>
						<%end if %>
						</table>
					<table border=0 cellpadding="0" cellspacing="3"width="60%" ID="Table5">
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font face="Arial Black">ABO</font></td>
							<td width="15%"><%=objRS("ABO")%></td>
							<td width="15%" bgcolor="#dbdbdb"><font face="Arial Black" >EPTS Score</font></td>
							<td width="20%"> <%=objRS("EPTSScore")%></td>
							<td width="10%" bgcolor="#dbdbdb"><font face="Arial Black">CPRA</font></td>
							<td width="25%"><%=objRS("CPRA")%></td>
					</tr>
					<%if len(objRS("GFRQualDate"))>0 then %>
					    <tr>
							<td colspan="2" bgcolor="#dbdbdb"><font face="Arial Black" >UNOS GFR Qualifying Date</font></td>
							<td> <%=objRS("GFRQualDate")%></td>
                            <td ></td>
							<td ></td>
                            <td ></td>
					</tr>
					<%end if %>
					<tr>
							<td bgcolor="#dbdbdb"><font face="Arial Black" >Has LRD?</font></td>
							<td> <%=objRS("HasLRD")%></td>
                            <td ></td>
							<td ></td>
                            <td ></td>
							<td ></td>
					</tr>
					</table>



					     <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc", Oconn, 1, 3

					   If not objRS1.EOF then %>
					    <p><Font color="#191995"  size=3><i>Donor Acceptance Criteria</i></font>

					    <hr color="#191995">
					    <Table border=1 cellpadding="0" cellspacing="0" width="60%">
                        <tr>
							<td width="10%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">High risk </td>
							<td width="10%" bgcolor="#dbdbdb" align="center">DCD Donor</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV Core Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">KDPI>85</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Enbloc kidney</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">A2/A2B Donor</td>
							<td width="15%" bgcolor="#dbdbdb" align="center">Comments</td>
						</tr>
						<%Do While Not objRS1.EOF %>
						<TR>
							<TD align="center"><%=objRS1("ReviewDate")%></TD>
							<TD align="center"><%=objRS1("AcceptHighRisk")%></TD>
							<TD align="center"><%=objRS1("AcceptDCD")%></TD>
							<TD align="center"><%=objRS1("AcceptHBcAb")%></TD>
							<TD align="center"><%=objRS1("AcceptHCAb")%></TD>
							<TD align="center"><%=objRS1("AcceptKDPI85")%></TD>
							<TD align="center"><%=objRS1("AcceptEnblocK")%></TD>
							<TD align="center"><%=objRS1("AcceptA2B")%></TD>
							<TD align="center"><%=objRS1("ReviewComment")%></TD>

						</TR>
						<%objRS1.MoveNext
							Loop %>
						</Table>
					    <%	End If
		              objRS1.Close
		                 Set objRS1 = Nothing %>


		             <p><Font color="#191995"  size=3><i>Patient Status</i></font>
		             <%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select distinct * from PatientStatus order by status", Oconn, 1, 3
								%>
							<Select name=txtPatientStatus ID="Select9">
							<option></option>
							<%
							'Loop through the recordset adding each status to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("Status")%>" <% If objRS("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
							<%=objRS4("Status")%></option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

							%>
							</select>

					<hr color="#191995">



					    <p><Font color="#191995"  size=3><i>Decision</i></font>

					<hr color="#191995">

					    <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from CommitteeConf where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3 %>
					   <Table border=0 cellpadding="0" cellspacing="0" width="60%" ID="Table13">
                        <tr>
                        <td  bgcolor="#dbdbdb">Conference Date</td>
								<td  ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS1("Committee")%>></td>
					    <tr>
					    <td bgcolor="#dbdbdb">Decision</td>
								<td ><Select name=txtDecision >
											<Option <% If objRS1("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS1("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS1("Decision")="Approved-COVID Wait Time" Then Response.Write "Selected"%>>Approved-COVID Wait Time
											<Option <% If objRS1("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS1("Decision")="Deferred-COVID Wait Time" Then Response.Write "Selected"%>>Deferred-COVID Wait Time
											<Option <% If objRS1("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option <% If objRS1("Decision")="Delisted" Then Response.Write "Selected"%>>Delisted
											<Option <% If objRS1("Decision")="Patient Withdraw" Then Response.Write "Selected"%>>Patient Withdraw
											<Option <% If objRS1("Decision")="Status Changed-Active to Hold" Then Response.Write "Selected"%>>Status Changed-Active to Hold
											<Option <% If objRS1("Decision")="Status Changed-Hold to Active" Then Response.Write "Selected"%>>Status Changed-Hold to Active
											<Option <% If objRS1("Decision")="Status Changed" Then Response.Write "Selected"%>>Status Changed
											<Option <% If objRS1("Decision")="Status Unchanged-Active" Then Response.Write "Selected"%>>Status Unchanged-Active
											<Option <% If objRS1("Decision")="Status Unchanged-Hold" Then Response.Write "Selected"%>>Status Unchanged-Hold
											<Option <% If objRS1("Decision")="Status Unchanged" Then Response.Write "Selected"%>>Status Unchanged
											<Option <% If objRS1("Decision")="Termination of Referral" Then Response.Write "Selected"%>>Termination of Referral
											</Select></td>
											</tr>
							<tr><td></td>
								<td><i>If Denied:</i><Select name=txtDenyOption >
											<Option  <% If objRS1("DenyOption")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS1("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option  <% If objRS1("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											<Option  <% If objRS1("DenyOption")="Can send records to other tx program" Then Response.Write "Selected"%>>Can send records to other tx program
											</Select>
											<br />
											<i>If Approved Pending:</i><input type=checkbox name="txtPendingFinClearance" value=1 <%if objRS1("PendingFinClearance") then Response.Write "CHECKED"%> >will be listed when financial clearance
									</td>
					     </tr>
					    <tr></tr>
					    <tr>
								<td bgcolor="#dbdbdb">Comments <br /><i>(will post in Communications)</i>:</td>
								<%if objRS1("CommCommentsSent") then%>
								<input type="hidden" name="txtCommComments" value="<%=objRS1("CommComments")%>" >
								<td ><%=objRS1("CommComments")%><br></td>
								<%else%>
								<td ><textarea rows=3 cols=75 name=txtCommComments ><%=objRS1("CommComments")%></textarea><br>
								<input type=checkbox name="txtCommCommentsSent" value=1  >Ready to Send to Communication</td>
								<%end If%>

						</tr>
						<%if Len(objRS1("ItemsPending"))>0 then%>
						<tr><td bgcolor="#dbdbdb">Other items pending</td>
						    <td ><%=objRS1("ItemsPending")%></td></tr>
						<%end If%>
					</Table>
					 <%If FullAccess then%>
								<p><input type=submit name=btnSubmit value="Save" ID="Submit9">
				        				<Input Type="reset" Value="Reset" ID="Reset4" NAME="Reset1">
				        	<%End If%>
					<%
		            objRS3.Close
		            Set objRS3 = Nothing %>
		            <%If objRS("organ")="Kidney" or objRS("organ")="Kidney&Pancreas" then %>
		             <p><Font color="#191995"  size=3><i>Indication for Kidney Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtIndOrganFailure" value=1 <%if objRS1("IndOrganFailure") then Response.Write "CHECKED"%>>End stage renal disease on dialysis
					<br /><font size=-1><input type=checkbox name="txtIndKStage4" value=1 <%if objRS1("IndKStage4") then Response.Write "CHECKED"%>>Stage 4 and 5 chronic kidney disease: approaching the need for dialysis. GFR (Glomerular Filtration Rate)/creatinine clearance < 20 cc/min
					<br />
					<br /><b>In addition, patient must meet the following criteria:</b>
					<br> - Have life expectancy of 5 years.
					<br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant.
					<br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill.
					<br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life.
					<br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant.
					
					<%end if %>
		            <%If objRS("organ")="Pancreas" or objRS("organ")="Kidney&Pancreas" then %>
		              <p><Font color="#191995"  size=3><i>Indication for Pancreas Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtIndType1DM" value=1 <%if objRS1("IndType1DM") then Response.Write "CHECKED"%>>Type 1 DM with
					<li>End organ damage (kidney disease, retinopathy, neuropathy)</li>
					<li>Frequent acute severe life threatening complications ( Hypoglycemic unawareness, marked hyperglycemia, ketoacidosis)</li>
					<li>Clinical and emotional issues with exogenous insulin therapy</li>
					<font size=-1><input type=checkbox name="txtIndType2DM" value=1 <%if objRS1("IndType2DM") then Response.Write "CHECKED"%>>Very select Type 2 DM with BMI<30 and insulin requirement and no evidence of insulin resistance in addition to the indications mentioned above for Type 1
					<br /><font size=-1><input type=checkbox name="txtIndPancreatectomy" value=1 <%if objRS1("IndPancreatectomy") then Response.Write "CHECKED"%>>Post prophylactic pancreatectomy
					<br />
					 <br /><b>In addition, patient must meet the following criteria:</b>
					<br> - Need for less than or equal to 2 units of insulin per kilogram body weight per day.
					 <br> - Have hypoglycemic unawareness, meaning that low blood sugar levels cannot be felt. Or have more than 500mg of protein in the urine per day while on optimal medical treatment.
					 <br> - Have life expectancy of 5 years.
					 <br> - Be between the age of 18 and 60 years old.
					 <br> - Have adequate nutritional status and appropriate physical conditioning to tolerate the transplant.
					 <br> - Have reliable, consistent caregivers. This means having friends or family available right after transplant 24 hours / day who can help drive you to and from appointments, help with house care needs, assist with your medicines and medical care, and who can be there to assist you if you become ill.
					  <br> - Demonstrate the ability to understand and manage or have someone help you manage the medical treatments that are needed to have a successful outcome after transplant. Since transplant is a treatment, not a cure, a patient takes medicines, has blood tests, and goes to doctor visits for the rest of his life.
					  <br> - Carry adequate insurance to cover the cost of transplant and medications needed after transplant.

					 <%end if %>
					 <%If objRS("organ")="Kidney" or objRS("organ")="Kidney&Pancreas" then %>
		            <p><Font color="#191995"  size=3><i>Relative Contraindications for Kidney Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtReasonGraftLoss" value=1 <%if objRS1("ReasonGraftLoss") then Response.Write "CHECKED"%>>Renal disease with a significant potential for recurrence and early kidney graft loss
					<br /><font size=-1><input type=checkbox name="txtReasonLupus" value=1 <%if objRS1("ReasonLupus") then Response.Write "CHECKED"%>>Active inflammatory kidney disease
					<br /><font size=-1><input type=checkbox name="txtReasonTreatInf" value=1 <%if objRS1("ReasonTreatInf") then Response.Write "CHECKED"%>>Acute or chronic medical condition such as active infection or open wound that requires ongoing treatment
					<br /><font size=-1><input type=checkbox name="txtReasonWeight" value=1 <%if objRS1("ReasonWeight") then Response.Write "CHECKED"%>>BMI>38
					<br /><font size=-1><input type=checkbox name="txtReasonAbdSurgery" value=1 <%if objRS1("ReasonAbdSurgery") then Response.Write "CHECKED"%>>Multiple prior abdominal surgeries
					<br /><font size=-1><input type=checkbox name="txtReasonOncology" value=1 <%if objRS1("ReasonOncology") then Response.Write "CHECKED"%>>History of malignancy within the window period for recurrence surveillance
					<br /><font size=-1><input type=checkbox name="txtReasonCardiac" value=1 <%if objRS1("ReasonCardiac") then Response.Write "CHECKED"%>>Significant cardiac disease
					<br /><font size=-1><input type=checkbox name="txtReasonVascular" value=1 <%if objRS1("ReasonVascular") then Response.Write "CHECKED"%>>Significant vascular disease including peripheral or cerebrovascular
					<br /><font size=-1><input type=checkbox name="txtReasonDecompensation" value=1 <%if objRS1("ReasonDecompensation") then Response.Write "CHECKED"%>>Medical conditions with substantial potential for decompensation and deterioration in quality of life after exposure to immunosuppression and kidney transplantation
					<br /><font size=-1><input type=checkbox name="txtReasonMobility" value=1 <%if objRS1("ReasonMobility") then Response.Write "CHECKED"%>>Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed
					<br /><font size=-1><input type=checkbox name="txtReasonInadequateSupport" value=1 <%if objRS1("ReasonInadequateSupport") then Response.Write "CHECKED"%>>Limited care support. Patients will need to continue to identify appropriate caregivers. Kidney  transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs. This includes incarceration preventing immediate access to adequate transplant medical care
					<br /><font size=-1><input type=checkbox name="txtReasonNotRelocating" value=1 <%if objRS1("ReasonNotRelocating") then Response.Write "CHECKED"%>>Inability to relocate to the greater Seattle area for at least 6 weeks after the transplant for ongoing specialized care, for those patients who reside away from immediate access to specialized care
					<br /><font size=-1><input type=checkbox name="txtReasonGraftFailureHx" value=1 <%if objRS1("ReasonGraftFailureHx") then Response.Write "CHECKED"%>>Failure of prior kidney graft from non-compliance
					<br /><font size=-1><input type=checkbox name="txtReasonLifeExpect" value=1 <%if objRS1("ReasonLifeExpect") then Response.Write "CHECKED"%>>Life expectancy less than 5 years
					<%end if %>
					 <%If objRS("organ")="Pancreas" or objRS("organ")="Kidney&Pancreas" then %>
		              <p><Font color="#191995"  size=3><i>Relative Contraindications for Pancreas Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtPReasonTreatInf" value=1 <%if objRS1("ReasonTreatInf") then Response.Write "CHECKED"%>>Acute or chronic medical condition such as active infection or open wound that requires ongoing treatment
					<br /><font size=-1><input type=checkbox name="txtPReasonAbdSurgery" value=1 <%if objRS1("ReasonAbdSurgery") then Response.Write "CHECKED"%>>Multiple prior abdominal surgeries
					<br /><font size=-1><input type=checkbox name="txtReasonGastroparesis" value=1 <%if objRS1("ReasonGastroparesis") then Response.Write "CHECKED"%>>Severe untreatable diabetic gastroparesis and/or bowel dismotility
					<br /><font size=-1><input type=checkbox name="txtPReasonOncology" value=1 <%if objRS1("ReasonOncology") then Response.Write "CHECKED"%>>History of malignancy within the window period for recurrence surveillance
					<br /><font size=-1><input type=checkbox name="txtPReasonVascular" value=1 <%if objRS1("ReasonVascular") then Response.Write "CHECKED"%>>Significant vascular disease including peripheral or cerebrovascular
					<br /><font size=-1><input type=checkbox name="txtPReasonDecompensation" value=1 <%if objRS1("ReasonDecompensation") then Response.Write "CHECKED"%>>Medical conditions with substantial potential for decompensation and deterioration in quality of life after exposure to immunosuppression and kidney transplantation
					<br /><font size=-1><input type=checkbox name="txtPReasonMobility" value=1 <%if objRS1("ReasonMobility") then Response.Write "CHECKED"%>>Limited mobility or inability to move and or walk, this includes the inability to participate in physical therapy as directed
					<br /><font size=-1><input type=checkbox name="txtPReasonInadequateSupport" value=1 <%if objRS1("ReasonInadequateSupport") then Response.Write "CHECKED"%>>Limited care support. Patients will need to continue to identify appropriate caregivers. Kidney  transplant candidates are required to identify several caregivers, including both a primary caregiver as well as one or more secondary caregivers who could assume care of the patient if the primary caregiver is unavailable or unable to provide all support needs. This includes incarceration preventing immediate access to adequate transplant medical care
					<br /><font size=-1><input type=checkbox name="txtPReasonNotRelocating" value=1 <%if objRS1("ReasonNotRelocating") then Response.Write "CHECKED"%>>Inability to relocate to the greater Seattle area for at least 6 weeks after the transplant for ongoing specialized care, for those patients who reside away from immediate access to specialized care
					<br /><font size=-1><input type=checkbox name="txtReasonPGraftFailureHx" value=1 <%if objRS1("ReasonPGraftFailureHx") then Response.Write "CHECKED"%>>Failure of prior pancreas graft from non-compliance
					<br /><font size=-1><input type=checkbox name="txtPReasonLifeExpect" value=1 <%if objRS1("ReasonLifeExpect") then Response.Write "CHECKED"%>>Life expectancy less than 5 years

					 <%end if %>
					  <%If objRS("organ")="Kidney" or objRS("organ")="Kidney&Pancreas" then %>
					   <p><Font color="#191995"  size=3><i>Absolute Contraindications for Kidney Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtReasonInfection" value=1 <%if objRS1("ReasonInfection") then Response.Write "CHECKED"%>>Chronic active infection that cannot be treated eg: as bone infection or decubitus ulcers
					<br /><font size=-1><input type=checkbox name="txtReasonCancer" value=1 <%if objRS1("ReasonCancer") then Response.Write "CHECKED"%>>Active malignancy /history of malignancy with a prohibitively high risk of cancer recurrence after transplant
					<br /><font size=-1><input type=checkbox name="txtReasonPulmonary" value=1 <%if objRS1("ReasonPulmonary") then Response.Write "CHECKED"%>>Severe pulmonary disease
					<br /><font size=-1><input type=checkbox name="txtReasonVesselDz" value=1 <%if objRS1("ReasonVesselDz") then Response.Write "CHECKED"%>>Severe blood vessel disease (peripheral, coronary, cerebral)
					<br /><font size=-1><input type=checkbox name="txtReasonAtheros" value=1 <%if objRS1("ReasonAtheros") then Response.Write "CHECKED"%>>Severe aortoiliac atherosclerosis precluding successful transplant or to induce significant risk to the patient from surgery (limb loss or death)
                    <br /><font size=-1><input type=checkbox name="txtReasonNutrition" value=1 <%if objRS1("ReasonNutrition") then Response.Write "CHECKED"%>>Severe malnutrition
					<br /><font size=-1><input type=checkbox name="txtReasonPsychia" value=1 <%if objRS1("ReasonPsychia") then Response.Write "CHECKED"%>>Severe debility
					<br /><font size=-1><input type=checkbox name="txtReasonObesity" value=1 <%if objRS1("ReasonObesity") then Response.Write "CHECKED"%>>Morbid obesity, defined as BMI>40
					<br /><font size=-1><input type=checkbox name="txtReasonAdvLDz" value=1 <%if objRS1("ReasonAdvLDz") then Response.Write "CHECKED"%>>Advanced liver disease where a patient is not eligible for simultaneous liver tx
					<br /><font size=-1><input type=checkbox name="txtReasonShortGut" value=1 <%if objRS1("ReasonShortGut") then Response.Write "CHECKED"%>>Short gut syndrome / severe malabsorption disorder
					<br /><font size=-1><input type=checkbox name="txtReasonHIV" value=1 <%if objRS1("ReasonHIV") then Response.Write "CHECKED"%>>HIV + status with CD4 counts < 200/mm3 / detectable viral load
					<br /><font size=-1><input type=checkbox name="txtReasonAnatomie" value=1 <%if objRS1("ReasonAnatomie") then Response.Write "CHECKED"%>>Anatomic issues technically precluding  the transplantation including multiple prior abdominal surgeries, radiation exposure, extensive scarring
					<br /><font size=-1><input type=checkbox name="txtReasonDrug" value=1 <%if objRS1("ReasonDrug") then Response.Write "CHECKED"%>>Active substance (which could include prescription medications, illicit drugs, alcohol and Marijuana) use deemed to be harmful by team member specialists
					<br /><font size=-1><input type=checkbox name="txtReasonTreatSubst" value=1 <%if objRS1("ReasonTreatSubst") then Response.Write "CHECKED"%>>Refusal of evaluation, treatment and follow up for substance use history when required
					<br /><font size=-1><input type=checkbox name="txtReasonSmoking" value=1 <%if objRS1("ReasonSmoking") then Response.Write "CHECKED"%>>Tobacco use
					<br /><font size=-1><input type=checkbox name="txtReasonNonCompl" value=1 <%if objRS1("ReasonNonCompl") then Response.Write "CHECKED"%>>History of noncompliance with high potential for noncompliance as assessed by the team member specialists
					<br /><font size=-1><input type=checkbox name="txtReasonPsychSo" value=1 <%if objRS1("ReasonPsychSo") then Response.Write "CHECKED"%>>Poorly controlled mental illness or mental illness that is refractory to treatment/medication
					<br /><font size=-1><input type=checkbox name="txtReasonRefuseBlood" value=1 <%if objRS1("ReasonRefuseBlood") then Response.Write "CHECKED"%>>A priori refusal of blood products by a patient with a significant likelyhood of requiring lifesaving blood products in the perioperative period
					<br /><font size=-1><input type=checkbox name="txtReasonMedsCompl" value=1 <%if objRS1("ReasonMedsCompl") then Response.Write "CHECKED"%>>Inability to personally understand and manage, or have a caregiver help to manage, the medical treatments that are needed for a successful transplant patient including inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed
					<br /><font size=-1><input type=checkbox name="txtReasonFin" value=1 <%if objRS1("ReasonFin") then Response.Write "CHECKED"%>>Inadequate insurance to cover the evaluation, pre-transplant care, transplant, and post-transplant care including medications



					  <%end if %>

					 <%If objRS("organ")="Pancreas" or objRS("organ")="Kidney&Pancreas" then %>
		            <p><Font color="#191995"  size=3><i>Absolute Contraindications for Pancreas Transplant </i></font>

					<hr color="#191995">

					<font size=-1><input type=checkbox name="txtPReasonInfection" value=1 <%if objRS1("ReasonInfection") then Response.Write "CHECKED"%>>Chronic active infection that cannot be treated eg: as bone infection or decubitus ulcers
					<br /><font size=-1><input type=checkbox name="txtPReasonCancer" value=1 <%if objRS1("ReasonCancer") then Response.Write "CHECKED"%>>Active malignancy /history of malignancy with a prohibitively high risk of cancer recurrence after transplant
					<br /><font size=-1><input type=checkbox name="txtPReasonPulmonary" value=1 <%if objRS1("ReasonPulmonary") then Response.Write "CHECKED"%>>Severe pulmonary disease
					<br /><font size=-1><input type=checkbox name="txtReasonThrombosis" value=1 <%if objRS1("ReasonThrombosis") then Response.Write "CHECKED"%>>Severe thrombophilia/hypercoagulability with significant risk of thrombosis (blood clot)
					<br /><font size=-1><input type=checkbox name="txtPReasonVesselDz" value=1 <%if objRS1("ReasonVesselDz") then Response.Write "CHECKED"%>>Severe blood vessel disease (peripheral, coronary, cerebral)
					<br /><font size=-1><input type=checkbox name="txtPReasonAtheros" value=1 <%if objRS1("ReasonAtheros") then Response.Write "CHECKED"%>>Severe aortoiliac atherosclerosis precluding successful transplant or to induce significant risk to the patient from surgery (limb loss or death)
                    <br /><font size=-1><input type=checkbox name="txtPReasonNutrition" value=1 <%if objRS1("ReasonNutrition") then Response.Write "CHECKED"%>>Severe malnutrition
					<br /><font size=-1><input type=checkbox name="txtPReasonPsychia" value=1 <%if objRS1("ReasonPsychia") then Response.Write "CHECKED"%>>Severe debility
					<br /><font size=-1><input type=checkbox name="txtReasonBMI30" value=1 <%if objRS1("ReasonBMI30") then Response.Write "CHECKED"%>>BMI>30
					<br /><font size=-1><input type=checkbox name="txtPReasonShortGut" value=1 <%if objRS1("ReasonShortGut") then Response.Write "CHECKED"%>>Short gut syndrome / severe malabsorption disorder
					<br /><font size=-1><input type=checkbox name="txtPReasonHIV" value=1 <%if objRS1("ReasonHIV") then Response.Write "CHECKED"%>>HIV + status with CD4 counts < 200/mm3 / detectable viral load
					<br /><font size=-1><input type=checkbox name="txtPReasonAnatomie" value=1 <%if objRS1("ReasonAnatomie") then Response.Write "CHECKED"%>>Anatomic issues technically precluding  the transplantation including multiple prior abdominal surgeries, radiation exposure, extensive scarring
					<br /><font size=-1><input type=checkbox name="txtPReasonDrug" value=1 <%if objRS1("ReasonDrug") then Response.Write "CHECKED"%>>Active substance (which could include prescription medications, illicit drugs, alcohol and Marijuana) use deemed to be harmful by team member specialists
					<br /><font size=-1><input type=checkbox name="txtPReasonTreatSubst" value=1 <%if objRS1("ReasonTreatSubst") then Response.Write "CHECKED"%>>Refusal of evaluation, treatment and follow up for substance use history when required
					<br /><font size=-1><input type=checkbox name="txtPReasonSmoking" value=1 <%if objRS1("ReasonSmoking") then Response.Write "CHECKED"%>>Tobacco use
					<br /><font size=-1><input type=checkbox name="txtPReasonNonCompl" value=1 <%if objRS1("ReasonNonCompl") then Response.Write "CHECKED"%>>History of noncompliance with high potential for noncompliance as assessed by the team member specialists
					<br /><font size=-1><input type=checkbox name="txtPReasonPsychSo" value=1 <%if objRS1("ReasonPsychSo") then Response.Write "CHECKED"%>>Poorly controlled mental illness or mental illness that is refractory to treatment/medication
					<br /><font size=-1><input type=checkbox name="txtPReasonRefuseBlood" value=1 <%if objRS1("ReasonRefuseBlood") then Response.Write "CHECKED"%>>A priori refusal of blood products by a patient with a significant likelyhood of requiring lifesaving blood products in the perioperative period
					<br /><font size=-1><input type=checkbox name="txtPReasonMedsCompl" value=1 <%if objRS1("ReasonMedsCompl") then Response.Write "CHECKED"%>>Inability to personally understand and manage, or have a caregiver help to manage, the medical treatments that are needed for a successful transplant patient including inability or unwillingness to take medications, attend all follow-up visits, and complete treatment or studies as prescribed
					<br /><font size=-1><input type=checkbox name="txtPReasonFin" value=1 <%if objRS1("ReasonFin") then Response.Write "CHECKED"%>>Inadequate insurance to cover the evaluation, pre-transplant care, transplant, and post-transplant care including medications

					 <%end if %>

		           <p><Font color="#191995"  size=3><i>Other Contraindications </i></font>

					<hr color="#191995">
					<%if Len(objRS1("OtherReason"))>0 then%>
						Other reason: <%=objRS1("OtherReason")%>
						<%end If%>
					<br /><textarea id="Textarea3" rows=3 cols=90 name="txtOtherContraindications" ID="Textarea3"><%=objRS1("OtherContraindications")%></textarea>


		            <p><%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit2">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset1">
					<%End If%>

					<p><Font color="#191995"  size=3><i>Testing/Consult Information</i></font>

					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qAdditionalStudies"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
							<tr>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Required</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Routine</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Phase2</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							    <td bgcolor="#dbdbdb" width="2%" align="center">MD Reviewed</td>
								<td bgcolor="#dbdbdb" align="center">High light</td>
							</tr>
							<tr>
								<td align="center"><Select name=txtNewStudy ID="Select5">
											<Option>
											<Option>Financial Initial Referral
											<Option>Records Requested
											<Option>Procedure Note
											<Option>Vaccination Records
											<Option>Recent H&P
											<Option>Dialysis Center Report
											<Option>Recent Labs
											<Option>Dietary
											<Option>GFR
											<Option>***CARDIAC***
											<Option>Cardiac Stress
											<Option>ECHO
											<Option>Cardiac Consult
											<Option>Cardiac Consult (Eastside Specialty Clinic)
											<Option>Cardiac MRI
											<Option>Coronary Angio
											<Option>Stress ECHO
											<Option>***VASCULAR***
											<Option>Duplex Carotid Arterial
											<Option>Duplex Low Ext Artery
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid, Iliac, Low Ext Artery
											<Option>CT Aortogram
											<Option>***GI***
											<Option>Abdominal US
											<Option>Renal US
											<Option>Abdominal CT
											<Option>Abdominal MRI
											<Option>Abdomen/Pelvis CT
											<Option>Abdomen/Pelvis CTA Runoff
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>Chest/Abdomen/Pelvis CT
											<Option>Chest/Abdomen/Pelvis CTA Runoff
											<Option>CT
											<Option>CT KUB
											<Option>CTA
											<Option>Colonoscopy
											<Option>EGD
											<Option>GI
											<Option>Venogram/Abdomen/Pelvis CT
											<Option>***UROLOGY***
											<Option>VCUG
											<Option>PVR
											<Option>PVR&Uroflow
											<option>Urology Consult
											<option>CXR
											<Option>EKG
											<Option>Pap Smear
											<Option>Pelvis CT
											<Option>Pelvis MRI
											<Option>Pelvis US
											<Option>Prostate Cancer - Surveillance
											<Option>Prostate Cancer - Prostatectomy
											<Option>Prostate Cancer - Radiation
											<Option>Mammogram
											<Option>Prostate Specific Antigen
											<Option>***IMMUNIZATION***
											<Option>PPD skin test
											<Option>Vaccinations
											<Option>Quantiferon - QFTB
											<Option>***CONSULTS***
											<Option>Allergy Consult
											<Option>D&A Assessment
											<Option>Diabetic Care Center Consult
											<Option>Dermatology Consult
											<Option>Endocrine Consult
											<Option>ENT Consult
											<Option>Financial Consult
											<Option>Glomerular Disease Kidney Clinic
											<Option>Hematology Consult
											<Option>Hepatology Consult
											<Option>ID Consult
											<Option>Neurology Consult
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Podiatry Consult
											<Option>Psych Consult
											<Option>Pulmonary Consult
											<Option>Rheumatology Consult
											<Option>Social Work
											<Option>Vascular Consult
											<Option>Dental
											<Option>Tx Nephrology Visit
											<Option>Tx Surgeon Visit
											<Option>Tx Team Visit
											<Option>Tx Education
											<Option>Tx Education Manual Link
											<Option>***OTHER***
											<Option>ABO
											<Option>ABGs
											<Option>Barium Enema
											<Option>Biopsy
											<Option>Brain MRI
											<Option>24CrCL/Total Protein
											<Option>Dexascan
											<Option>EUS
											<Option>Fibroscan
											<Option>Fitness/Exercise
											<Option>Head CT
											<Option>MORL
											<Option>Neck CT
											<Option>PET CT
											<Option>PFT
											<Option>Pre Transplant Consents
											<Option>PVD
											<Option>R:R Variability
											<Option>Stop Smoking
											<Option>Strict Adherence
											<Option>Thyroid Function test
											<Option>Thyroid Sestamibi
											<Option>Thyroid US
											<Option>Tx Caregiver Requirement
											<Option>UGI with SBFT
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ID="Text6"></td>
								<td align="center"><input type=checkbox name=txtNewRequired value=1 ID="Checkbox3"></td>
								<td align="center"><input type=checkbox name=txtNewRoutine value=1 ID="Checkbox4"></td>
								<td align="center"><input type=checkbox name=txtNewPhase2 value=1 ID="Checkbox5"></td>
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><textarea rows=4 cols=50 name=txtNewFindings></textarea></td>
                                <td align="center"><textarea rows=4 cols=20 name=txtNewMDReviews ID="Textarea7"></textarea></td>
								<td></td>
							</tr>
							<%
							Do While not objRS4.EOF
							%>
							<tr>
								<td align="center"><%=objRS4("Study")%><%If Len(objRS4("Other"))>0 then response.write "<br>"&objRS4("Other")%></td>
								<td align="center"><input type=checkbox name="txtRequired<%=objRS4("StudyID")%>" value=1 <% If objRS4("Required") Then Response.Write "CHECKED"%> ID="Checkbox1"></td>
								<td align="center"><input type=checkbox name="txtRoutine<%=objRS4("StudyID")%>" value=1 <% If objRS4("Routine") Then Response.Write "CHECKED"%> ID="Checkbox2"></td>
								<td align="center"><input type=checkbox name="txtPhase2<%=objRS4("StudyID")%>" value=1 <% If objRS4("Phase2") Then Response.Write "CHECKED"%> ID="Checkbox6"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td  <%if objRS4("Highlighted") then Response.Write " bgcolor='yellow'" %>><font size=+0.5> <%If len(objRS4("Findings"))> 0 then response.write Replace(objRS4("Findings"),vbCrLf,"<BR>")%></font></td>
                               <td  <%if objRS4("Highlighted") then Response.Write " bgcolor='yellow'" %>>  <font size=+0.5><%If len(objRS4("MDReviews"))> 0 then response.write Replace(objRS4("MDReviews"),vbCrLf,"<BR>")%></font></td>
                                <td align="center"><input type=checkbox name="txthighlighted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Highlighted") Then Response.Write "CHECKED"%> ><br /></td>

							</tr>

							<%
							objRS4.MoveNext
							Loop%>
						</table>

					<%
						objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
					<hr>
					<p><Font color="#191995"  size=3><i>Conference Attendees</i></font>

					<hr color="#191995">


					<Table border=0 cellpadding="0" cellspacing="0" width="60%" ID="Table4">
					<tr>
								<td width="15%" bgcolor="#dbdbdb">Attendings</td>
								<td width="15%" bgcolor="#dbdbdb">Attendings</td>
								<td width="15%" bgcolor="#dbdbdb">Other</td>
								<td width="10%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="15%" bgcolor="#dbdbdb">Dietitians</td>
								<td width="15%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="15%" bgcolor="#dbdbdb">Other Tx Team</td>
								<td width="15%" bgcolor="#dbdbdb">Other Tx Team</td>
						</tr>

						<%


						Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Inactive='0' and  Job='MD'and  EmployeeID in ('58','110','128','433','499','150','170','211','304','362','445','446','447','455','456','474','610','619','718','912','922','685') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where Inactive='0' and  Job='SW' and  EmployeeID in ('89','683','668') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where Inactive='0' and   Job='Dietician' and  EmployeeID in ('92','178','519','524') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Inactive='0' and   Job='Nurse' and  EmployeeID in ('77','134','900','332','457', '653','500','516','488','588','866')  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where Inactive='0' and  EmployeeID in ('97','357','801','165','249','550','638','520','821','568','654','745','858','830','855','544','337','889')  Order by  EmployLName, EmployFName", Oconn, 1, 3
											%>
						<tr>
							<td >
							<select name=txtMD1>
							<option></option>
							<%if Len(objRS1("MD1ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD1ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD1ID")%>" <% If objRS1("MD1ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD1ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							objRSMD.MoveFirst
    						End If%>
							</select>
							</td>
							<td >
							<select name=txtMD5>
							<option></option>
							<%if Len(objRS1("MD5ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD5ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD5ID")%>" <% If objRS1("MD5ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD5ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							End If%>
							</select>
							</td>

							<td><input type=text name=txtOtherMD1 maxlength=50 size=20 value="<%=objRS1("OtherMD1")%>"></td>
							<td >
							<select name=txtSW1>
							<option></option>
							<%if Len(objRS1("SW1ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("SW1ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("SW1ID")%>" <% If objRS1("SW1ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS1("SW1ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							End IF%>
							</select>
							</td>
							<td >
							<select name=txtDiet1>
							<option></option>
							<%if Len(objRS1("Diet1ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("Diet1ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("Diet1ID")%>" <% If objRS1("Diet1ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS1("Diet1ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							End If%>
							</select>
							</td>
							<td >
							<select name=txtTxCoord1>
							<option></option>
							<%if Len(objRS1("TxCoord1ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxCoord1ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxCoord1ID")%>" <% If objRS1("TxCoord1ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxCoord to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS1("TxCoord1ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							End If%>
							</select>
							</td>
                            <td >
							<select name=txtTxTeam1>
							<option></option>
							<%if Len(objRS1("TxTeam1ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam1ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam1ID")%>" <% If objRS1("TxTeam1ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam1ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End If%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam5>
							<option></option>
							<%if Len(objRS1("TxTeam5ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam5ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam5ID")%>" <% If objRS1("TxTeam5ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam5ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End If%>
							</select>
							</td>
						</tr>
						<tr>
							<td >
							<select name=txtMD2>
							<option></option>
							<%if Len(objRS1("MD2ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD2ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD2ID")%>" <% If objRS1("MD2ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD2ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							End If%>
							</select>
							</td>
							<td >
							<select name=txtMD6>
							<option></option>
							<%if Len(objRS1("MD6ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD6ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD6ID")%>" <% If objRS1("MD6ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD6ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							End If%>
							</select>
							</td>

							<td><input type=text name=txtOtherMD2 maxlength=50 size=20 value="<%=objRS1("OtherMD2")%>"></td>
							<td >
							<select name=txtSW2>
							<option></option>
							<%if Len(objRS1("SW2ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("SW2ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("SW2ID")%>" <% If objRS1("SW2ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS1("SW2ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							End IF%>
							</select>
							</td>

							<td >
							<select name=txtDiet2>
							<option></option>
							<%if Len(objRS1("Diet2ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("Diet2ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("Diet2ID")%>" <% If objRS1("Diet2ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS1("Diet2ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							End IF%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord2>
							<option></option>
							<%if Len(objRS1("TxCoord2ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxCoord2ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxCoord2ID")%>" <% If objRS1("TxCoord2ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS1("TxCoord2ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							End IF%>
							</select>
							</td>
                            <td >
							<select name=txtTxTeam2>
							<option></option>
							<%if Len(objRS1("TxTeam2ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam2ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam2ID")%>" <% If objRS1("TxTeam2ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam2ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End IF%>
							</select>
							</td>
							 <td >
							<select name=txtTxTeam6>
							<option></option>
							<%if Len(objRS1("TxTeam6ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam6ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam6ID")%>" <% If objRS1("TxTeam6ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam6ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End IF%>
							</select>
							</td>
						</tr>
						<tr>
							<td >
							<select name=txtMD3>
							<option></option>
							<%if Len(objRS1("MD3ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD3ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD3ID")%>" <% If objRS1("MD3ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD3ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							End If%>
							</select>
							</td>
							<td >
							<select name=txtMD7>
							<option></option>
							<%if Len(objRS1("MD7ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD7ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD7ID")%>" <% If objRS1("MD7ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD7ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop


							objRSMD.MoveFirst


							End If%>
							</select>
							</td>

							<td><input type=text name=txtOtherMD3 maxlength=50 size=20 value="<%=objRS1("OtherMD3")%>"></td>
							<td >
							<select name=txtSW3>
							<option></option>
							<%if Len(objRS1("SW3ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("SW3ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("SW3ID")%>" <% If objRS1("SW3ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS1("SW3ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop


							objRSSW.MoveFirst


							End IF%>
							</select>
							</td>
							<td >
							<select name=txtDiet3>
							<option></option>
							<%if Len(objRS1("Diet3ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("Diet3ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("Diet3ID")%>" <% If objRS1("Diet3ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS1("Diet3ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop


							objRSDiet.MoveFirst


							End If%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord3>
							<option></option>
							<%if Len(objRS1("TxCoord3ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxCoord3ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxCoord3ID")%>" <% If objRS1("TxCoord3ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS1("TxCoord3ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop


							objRSTx.MoveFirst


							End If%>
							</select>
							</td>
                             <td >
							<select name=txtTxTeam3>
							<option></option>
							<%if Len(objRS1("TxTeam3ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam3ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam3ID")%>" <% If objRS1("TxTeam3ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam3ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End If%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam7>
							<option></option>
							<%if Len(objRS1("TxTeam7ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam7ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam7ID")%>" <% If objRS1("TxTeam7ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam7ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End If%>
							</select>
							</td>
						</tr>

						<tr>
							<td >
							<select name=txtMD4>
							<option></option>
							<%if Len(objRS1("MD4ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD4ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD4ID")%>" <% If objRS1("MD4ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD4ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							objRSMD.MoveFirst

							End If%>
							</select>
							</td>

							<td >
							<select name=txtMD8>
							<option></option>
							<%if Len(objRS1("MD8ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("MD8ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("MD8ID")%>" <% If objRS1("MD8ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each MD to the combo box
							Do While Not objRSMD.EOF%>
							<option value="<%=objRSMD("EmployeeID")%>" <% If objRS1("MD8ID")=objRSMD("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSMD("EmployLName")%></option>

							<%
							objRSMD.MoveNext
							Loop

							'Close and dereference database objects
							objRSMD.Close
							Set objRSMD = Nothing


							End If%>
							</select>
							</td>
							<td><input type=text name=txtOtherMD4 maxlength=50 size=20 value="<%=objRS1("OtherMD4")%>"></td>
							<td >
							<select name=txtSW4>
							<option></option>
							<%if Len(objRS1("SW4ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("SW4ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("SW4ID")%>" <% If objRS1("SW4ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each SW to the combo box
							Do While Not objRSSW.EOF%>
							<option value="<%=objRSSW("EmployeeID")%>" <% If objRS1("SW4ID")=objRSSW("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSSW("EmployLName")%></option>

							<%
							objRSSW.MoveNext
							Loop

							'Close and dereference database objects
							objRSSW.Close
							Set objRSSW = Nothing

							End IF%>
							</select>
							</td>
							<td >
							<select name=txtDiet4>
							<option></option>
							<%if Len(objRS1("Diet4ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("Diet4ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("Diet4ID")%>" <% If objRS1("Diet4ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Diet to the combo box
							Do While Not objRSDiet.EOF%>
							<option value="<%=objRSDiet("EmployeeID")%>" <% If objRS1("Diet4ID")=objRSDiet("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSDiet("EmployLName")%></option>

							<%
							objRSDiet.MoveNext
							Loop

							'Close and dereference database objects
							objRSDiet.Close
							Set objRSDiet = Nothing

							End If%>
							</select>
							</td>

							<td >
							<select name=txtTxCoord4>
							<option></option>
							<%if Len(objRS1("TxCoord4ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxCoord4ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxCoord4ID")%>" <% If objRS1("TxCoord4ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each Tx to the combo box
							Do While Not objRSTx.EOF%>
							<option value="<%=objRSTx("EmployeeID")%>" <% If objRS1("TxCoord4ID")=objRSTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSTx("EmployLName")%></option>

							<%
							objRSTx.MoveNext
							Loop

							'Close and dereference database objects
							objRSTx.Close
							Set objRSTx = Nothing

							End IF%>
							</select>
							</td>
                            <td >
							<select name=txtTxTeam4>
							<option></option>
							<%if Len(objRS1("TxTeam4ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam4ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam4ID")%>" <% If objRS1("TxTeam4ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam4ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							objRSOtherTx.MoveFirst


							End If%>
							</select>
							</td>
							<td >
							<select name=txtTxTeam8>
							<option></option>
							<%if Len(objRS1("TxTeam8ID"))>0 then
							Set objRSEmploy =  Server.CreateObject("ADODB.Recordset")
						    objRSEmploy.Open "Select * from Employees where  EmployeeID='"&objRS1("TxTeam8ID")&"' ", Oconn, 1, 3%>
						    <option value="<%=objRS1("TxTeam8ID")%>" <% If objRS1("TxTeam8ID")=objRSEmploy("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSEmploy("EmployLName")%></option>
							<%objRSEmploy.Close
					  			Set objRSEmploy = Nothing %>
							<%Else
							'Loop through the recordset adding each TxTeam to the combo box
							Do While Not objRSOtherTx.EOF%>
							<option value="<%=objRSOtherTx("EmployeeID")%>" <% If objRS1("TxTeam8ID")=objRSOtherTx("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRSOtherTx("EmployLName")%></option>

							<%
							objRSOtherTx.MoveNext
							Loop


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							End If%>
							</select>
							</td>
						</tr>



						</table>
						<hr />

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End If%>
								Letter sent on
							    <%If Len(objRS1("LetterSentDate"))>0 then%>
							    <%=objRS1("LetterSentDate")&" by "&objRS1("LetterSentDateBy")%>
							    <%else%>
							    <input type=text name=txtLetterSentDate onBlur="validate_date(this,'Sent Date')" maxlength=10  size=9 >
							    <%end If%>
								</form></td>

                             <%if Len(objRS1("MinutesAuthDate"))>0 then %>
						        	<td><i><%="Committee Summary Note authenticated on " &objRS1("MinutesAuthDate")&" by "&objRS1("MinutesAuthBy")%></i></td>
						        <%else %>
						            <td><form target="report"  action="KPcommitteeSummary.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form10">
						            <input type=submit name=btnSubmit value="View Summary Note" ID="Submit8"></form></td>
						        <%end if %>


						        <td><form target="report"  action="../reports/LetterFromCommittee.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form2">
					                <input type=submit name=btnSubmit value="Preview Letter to Patient" ID="Submit3"></form></td>
						</tr>

						<tr>
						    <td></td>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterChemicalDependency.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form6">
					<input type=submit name=btnSubmit value="Chemical Dependency Letter" ID="Submit5"></form></td>
						</tr>
						<tr>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterKPTermination.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form4">
					<input type=submit name=btnSubmit value="Termination Letter to Referring MD" ID="Submit11"></form></td>
						    <td><form target="report"  action="../reports/LetterKPLabs.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form7">
					<input type=submit name=btnSubmit value="Labs to Referring MD" ID="Submit6"></form></td>
						</tr>
						<tr>
						    <td></td>
						    <td></td>
						    <td><form target="report"  action="../reports/LetterCoverFaxHLA.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form8">
					<input type=submit name=btnSubmit value="HLA Discarding Fax" ID="Submit7"></form></td>
						</tr>

					</table>


				<%	'Close and dereference database objects

                    objRS1.Close
		            Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


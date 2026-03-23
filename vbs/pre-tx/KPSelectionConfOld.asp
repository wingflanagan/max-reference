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
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "

					strSQL = strSQL & ", HasLRD = '" &Cstr(Request.Form("txtLRD")) & "' "
					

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", SpecConsider = '"& Cstr(newstr(Request.Form("txtSpecConsider"))) & "'"
					strSQL = strSQL & ", MedUrgency = '"& Cstr(Request.Form("txtMedUrgency")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DialysisType = '" &Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", PrevAbdSurg = '" &Cstr(Request.Form("txtPrevAbdSurg")) & "'"
					strSQL = strSQL & ", PrevAbdSurgDetail = '" &Cstr(newstr(Request.Form("txtPrevAbdSurgDetail"))) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"
					strSQL = strSQL & ", SWIssues = '" &Cstr(newstr(Request.Form("txtSWIssues"))) & "'"
					strSQL = strSQL & ", NutritionIssues = '" &Cstr(newstr(Request.Form("txtNutritionIssues"))) & "'"
					strSQL = strSQL & ", Transfusions = '" &Cstr(Request.Form("txtTransfusion")) & "' "
					strSQL = strSQL & ", NumberTransfu = '" &Cstr(Request.Form("txt#Transfu")) & "' "
					If Len(Request.Form("txtECDEligible"))>0 then
					If Request.Form("txtECDEligible") = 1 Then
					strSQL = strSQL & ", ECDEligible = 1 "
					elseIf Request.Form("txtECDEligible") = 0 Then
					strSQL = strSQL & ", ECDEligible = 0 "
					End If
					End If
					If Len(Request.Form("txtHRDEligible"))>0 then
					If Request.Form("txtHRDEligible") = 1 Then
					strSQL = strSQL & ", HRDEligible = 1 "
					elseIf Request.Form("txtHRDEligible") = 0 Then
					strSQL = strSQL & ", HRDEligible = 0 "
					End If
					End If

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", KPrimDx = '" &Cstr(Request.Form("txtKPrimDx")) & "'"
					strSQL = strSQL & ", KPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtKPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", PPrimDx = '" &Cstr(Request.Form("txtPPrimDx")) & "'"
					strSQL = strSQL & ", PPrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPPrimDxSpecify"))) & "'"
					strSQL = strSQL & ", OtherDx = '" &Cstr(newstr(Request.Form("txtOtherDx"))) & "'"
					If Len(Request.Form("txtFirstDialysis"))=0 Then
						strSQL = strSQL & ", FirstDialysis = Null"
					Else
						strSQL = strSQL & ", FirstDialysis = '"& Cstr(Request.Form("txtFirstDialysis"))&"'"
					End If
					If Len(Request.Form("txtAgeOnset"))=0 Then
						strSQL = strSQL & ", AgeOnset = Null"
					Else
						strSQL = strSQL & ", AgeOnset = "& CLng(Request.Form("txtAgeOnset"))
					End If
					strSQL = strSQL & ", AgeOnsetST = '"& Cstr(Request.Form("txtAgeOnsetST"))& "'"

					strSQL = strSQL & ", Pregnancies = '"& Cstr(Request.Form("txtPregnancies"))& "'"
					If Len(Request.Form("txtCPRA"))=0 Then
						strSQL = strSQL & ", CPRA = Null"
					Else
						strSQL = strSQL & ", CPRA = "& CLng(Request.Form("txtCPRA"))
					End If
					If Len(Request.Form("txtGFRScore"))=0 Then
						strSQL = strSQL & ", GFRScore = Null"
					Else
						strSQL = strSQL & ", GFRScore = "& CDbl(Request.Form("txtGFRScore"))
					End If
					strSQL = strSQL & ", AcceptKDPI0MismatchLocal = '"& Cstr(Request.Form("txtAcceptKDPI0MismatchLocal"))& "'"
					strSQL = strSQL & ", AcceptKDPI0MismatchImport = '"& Cstr(Request.Form("txtAcceptKDPI0MismatchImport"))& "'"
					strSQL = strSQL & ", AcceptKDPInon0MismatchLocal = '"& Cstr(Request.Form("txtAcceptKDPInon0MismatchLocal"))& "'"
					strSQL = strSQL & ", AcceptKDPInon0MismatchImport = '"& Cstr(Request.Form("txtAcceptKDPInon0MismatchImport"))& "'"
					If Len(Request.Form("txtKDPI50Candidate"))>0 then
					If Request.Form("txtKDPI50Candidate") = 1 Then
					strSQL = strSQL & ", KDPI50Candidate = 1 "
					elseIf Request.Form("txtKDPI50Candidate") = 0 Then
					strSQL = strSQL & ", KDPI50Candidate = 0 "
					End If
					End If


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
					
					
					'Insert reminder for kp program when letter is sent and committee decision is Deferred or Apporved Pending
					If  Len(Request.Form("txtLetterSentDate"))>0 and (Request.Form("txtDecision")="Deferred" or  Request.Form("txtDecision")="Approved Pending") Then
					
					        strInsert = "Insert into Reminder (PatientID "
					        strValues = "Values (" &CStr(Request.QueryString("ID"))&" "

					        'Add the value if present
					        strInsert = strInsert & ", ReminderDate"
					        strValues = strValues &", '"&DateAdd("m",3,Request.Form("txtLetterSentDate"))&"' "
        					
					        strInsert = strInsert & ", ReminderFor"
					        strValues = strValues &", '" & Cstr(UserRS("UserName"))& "' "
        				
        					       				
					        strInsert = strInsert & ", Reminder"
					        strValues = strValues &", 'Check work up after 3 months of Selection Committee decision' "
        					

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
										
							myMail.To="kamis@u.washington.edu; kzeiss@u.washington.edu"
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
										
							myMail.To="kamis@u.washington.edu; kzeiss@u.washington.edu"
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
                    If Request.Form("txtDecision")="Approved Pending-Team Visit"  then
                    strSQL = strSQL & " PatientStatus = 'Approved Pending'"
                    ElseIf Request.Form("txtDecision")="Surgeon Evaluation" or Request.Form("txtDecision")="Status Changed" or Request.Form("txtDecision")="Status Unchanged"  then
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
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("StudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(Request.Form("txtOther"&objRS1("StudyID")))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						If Request.Form("txtAtUW"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", AtUW = 1 "
						Else strSQL = strSQL & ", AtUW = 0 "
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
						
						If Request.Form("txtMiscellaneous"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Miscellaneous = 1 "
						Else strSQL = strSQL & ", Miscellaneous = 0 "
						End If
						
						strSQL = strSQL & ", MDReviews = '"& Cstr(newstr(Request.Form("txtMDReviews"&objRS1("StudyID"))))&"'"
						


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

						If Request.Form("txtDelete"&objRS1("StudyID"))=1 then
							Set objRS =  Server.CreateObject("ADODB.Recordset")
							objRS.Open "Select* from AdditionalStudies where (StudyID =" &objRS1("StudyID")&")", oConn, 1, 3
							objRS.Delete

							'Close and dereference database objects
							objRS.Close
							Set objRS = Nothing
						End IF


						If Request.Form("txtStudy"&objRS1("StudyID"))="PPD skin test" then

						Set objRS =  Server.CreateObject("ADODB.Recordset")
						objRS.Open "Select* from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3

						If  objRS.EOF then
							'Start building the SQL string
							strInsert = "Insert into IDClinical (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							If Len(Request.Form("txtDate"&objRS1("StudyID")))>0 Then
							strInsert = strInsert & ", PPDSkin"
							strValues = strValues &", 'Yes' "
							strInsert = strInsert & ", PPDSkinDate"
							strValues = strValues &", '"& Cstr(Request.Form("txtDate"&objRS1("StudyID"))) & "'"
							End If
							If Len(Request.Form("txtFindings"&objRS1("StudyID")))>0 Then
							strInsert = strInsert & ", PPDSkinDetail"
							strValues = strValues &", '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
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

						Else
							'Start building the SQL string to update insurance table
							strSQL = "UPDATE IDClinical SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"


							If Len(Request.Form("txtDate"&objRS1("StudyID")))>0 Then
							strSQL = strSQL & ", PPDSkin = 'Yes'"
							strSQL = strSQL & ", PPDSkinDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID"))) & "'"
							End If
							If Len(Request.Form("txtFindings"&objRS1("StudyID")))>0 Then
							strSQL = strSQL & ", PPDSkinDetail =  '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
							End If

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


							End If
						objRS.Close
						Set objRS = Nothing
						ENd If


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

						If Request.Form("txtNewAtUW")=1 Then
						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 1 "
						End If
						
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
						
						If Request.Form("txtNewMiscellaneous")=1 Then
						strInsert = strInsert & ", Miscellaneous"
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



						If Request.Form("txtNewStudy")="PPD skin test" then

						Set objRS =  Server.CreateObject("ADODB.Recordset")
						objRS.Open "Select* from IDClinical where (PatientID =" & Request.QueryString("ID")&")  ", oConn, 1, 3

						If  objRS.EOF then
							'Start building the SQL string
							strInsert = "Insert into IDClinical (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							If Len(Request.Form("txtNewDate"))>0 Then
							strInsert = strInsert & ", PPDSkin"
							strValues = strValues &", 'Yes' "
							strInsert = strInsert & ", PPDSkinDate"
							strValues = strValues &", '"& Cstr(Request.Form("txtNewDate")) & "'"
							End If
							If Len(Request.Form("txtNewFindings"))>0 Then
							strInsert = strInsert & ", PPDSkinDetail"
							strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewFindings")))&"'"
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

						Else
							'Start building the SQL string to update insurance table
							strSQL = "UPDATE IDClinical SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"


							If Len(Request.Form("txtNewDate"))>0 Then
							strSQL = strSQL & ", PPDSkin = 'Yes'"
							strSQL = strSQL & ", PPDSkinDate = '"& Cstr(Request.Form("txtNewDate")) & "'"
							End If
							If Len(Request.Form("txtNewFindings"))>0 Then
							strSQL = strSQL & ", PPDSkinDetail =  '"& Cstr(newstr(Request.Form("txtNewFindings")))&"'"
							End If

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


							End If
						objRS.Close
						Set objRS = Nothing
						ENd If



					End If

					objRS1.Close
					Set objRS1 = Nothing


				End If


					
					

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from CommitteeConf where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3 
					        
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from max_adm.BodyMeasure Where PatientID =" & Request.QueryString("ID")&" and MeasureDate<='" &objRS1("Committee")&"' and WCcm is not null Order by MeasureDate DESC", Oconn, 1, 3

					%>
					<hr>
					<table border="0" cellpadding="0" cellspacing="0"  bgcolor="#dbdbdb" ID="Table1">
							<tr align="right">
								<td width="30%" align="left" ><Font color="#191995"  size=3><b>Age: <%=objRS2("PatientAge")%> years</b></Font>
								<br><br><Font color="#191995" size=3><b>Weight: <%=objRS("kgWeight")%>kg.</b></Font>
								<br><br><Font color="#191995" size=3><b>BMI: <%If len(objRS("BMI"))>0 then response.Write Round(objRS("BMI"),1)%></b></Font>
								<%if not objRS3.EOF then %>
								<br><br><Font color="#191995" size=3><b>WC: <%If len(objRS3("WCcm"))>0 then response.Write objRS3("WCCm")&"cm."%></b></Font>
								<br><Font color="#191995" size=3><b>Percentile: <%=objRS3("WCPercentile")%></b></Font></td>
								<%end if %>
								<td width="30%" align="left"><Font color="#191995"  size=3>	<b>Gender: <%=objRS2("Gender")%></b></Font>
								<br><br><Font color="#191995"  size=3><b>Language: <%=objRS2("PrimLanguage")%> <% If objRS2("Interpreter")=True Then Response.Write  " Interpreter needed"%></b></Font>
								<br><br><Font color="#191995" size=3><b>Height: <%=objRS("cmHeight")%>cm.</b></Font>
								
								</td>
								<td width="40%">
								<%
            					Set rs = oConn.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&Request.QueryString("ID")&" ORDER BY PicSeq desc")
            					If rs.EOF Then
                					Response.Write "<img src=../pictures/"&objRS2("HospitalNum")&".jpg border=0 width=300 height=200>"
                				Else
                				   	Response.Write "<img src="&Session("max2Url")&"picDownload.aspx?ID="&Request.QueryString("ID")&"&PicSeq="&rs("PicSeq")&" border=0 width=300 height=200>"
                				End If
					  			rs.Close
					  			Set rs = Nothing
                				%>
								</td>
							</tr>
					</table>
					<p><Font color="#191995"  size=3><i>Conference Attendees</i></font>

					<hr color="#191995">
					<form action="KPSelectionConf.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form1">
					<input type="hidden" name="Action" value="Update" ID="Hidden1">
									
					
						
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
					<tr>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="20%" bgcolor="#dbdbdb">Attendings</td>
								<td width="23%" bgcolor="#dbdbdb">Other</td>
								<td width="20%" bgcolor="#dbdbdb">Social Workers</td>
								<td width="17%" bgcolor="#dbdbdb">Dietitians</td>
								<td width="20%" bgcolor="#dbdbdb">Tx Coordinators</td>
								<td width="20%" bgcolor="#dbdbdb">Other Tx Team</td>
						</tr>

						<%
						

						Set objRSMD =  Server.CreateObject("ADODB.Recordset")
							objRSMD.Open "Select * from Employees where Inactive='0' and  Job='MD'and  EmployeeID in ('58','110','128','433','499','150','170','211','304','362','445','446','447','455','456','474','610','619','718') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSSW =  Server.CreateObject("ADODB.Recordset")
						    objRSSW.Open "Select * from Employees where Inactive='0' and  Job='SW' and  EmployeeID in ('89','229','280') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSDiet =  Server.CreateObject("ADODB.Recordset")
						    objRSDiet.Open "Select * from Employees where Inactive='0' and   Job='Dietician' and  EmployeeID in ('178','519') Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSTx =  Server.CreateObject("ADODB.Recordset")
						    objRSTx.Open "Select * from Employees where Inactive='0' and   Job='Nurse' and  EmployeeID in ('77','134','332','457', '653','500','516','488','588')  Order by  EmployLName, EmployFName", Oconn, 1, 3
						Set objRSOtherTx =  Server.CreateObject("ADODB.Recordset")
						    objRSOtherTx.Open "Select * from Employees where Inactive='0' and  EmployeeID in ('357','252','165','249','550','638','520','568')  Order by  EmployLName, EmployFName", Oconn, 1, 3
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


							'Close and dereference database objects
							objRSOtherTx.Close
							Set objRSOtherTx = Nothing


							End If%>
							</select>
							</td>
						</tr>

						

						</table>

                        
                    <%objRS1.Close
					Set objRS1 = Nothing %>
					
						<p><Font color="#191995"  size=3><i>Medical Information</i></font>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
								<td width="38%"><font face="Arial Black"><font color="Purple">Diagnosis</font></td>
								<td width="24%" bgcolor="#dbdbdb">Patient Medical Urgency Status:</td>
								<td  width="38%"><Select name=txtMedUrgency ID="Select1">
											<Option <% If objRS("MedUrgency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedUrgency")="Active" Then Response.Write "Selected"%>>Active
											<Option <% If objRS("MedUrgency")="Active-Medically urgent" Then Response.Write "Selected"%>>Active-Medically urgent
											<Option <% If objRS("MedUrgency")="Active-Critical Status" Then Response.Write "Selected"%>>Active-Critical Status
											<Option <% If objRS("MedUrgency")="Temporarily Inactive" Then Response.Write "Selected"%>>Temporarily Inactive
											</Select></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Kidney Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from KDiagnosis order by KDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtKPrimDx ID="Select2">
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
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtKPrimDxSpecify maxlength=50 size=44 value="<%=objRS("KPrimDxSpecify")%>" ID="Text1"></td>
						</tr>
						<tr ></tr>
						<tr>
									<td  bgcolor="#dbdbdb"><font color="Purple">Pancreas Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from PDiagnosis order by PDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPPrimDx ID="Select3">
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
									<td bgcolor="#dbdbdb" align="right"><font color="Purple">Specify:</td>
									<td colspan="2"><input type=text name=txtPPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PPrimDxSpecify")%>" ID="Text2"></td>
						</tr>
						<tr></tr>
						</Table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="18%" bgcolor="#dbdbdb"><font face="Arial Black"><font color="Purple">Diabetes</font></td>
							<td ><Select name=txtDiabetes ID="Select4">
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
							<td  bgcolor="#dbdbdb"><font color="Purple">Age of diabetes onset</td>
							<td ><input type=text name=txtAgeOnset maxlength=3 onBlur="checkNumeric(this,0,200,'','','');" size=2 value="<%=objRS("AgeOnset")%>" ID="Text3">yrs</td>

					</tr>
					<tr></tr>

					<tr>
							<td bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Dialysis</font></td>
							<td><Select name=txtDialysis ID="Select7">
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>

							<td  bgcolor="#dbdbdb"><font color="Purple">Date first dialyzed</td>
							<td ><input type=text name=txtFirstDialysis size=8 onBlur="validate_date(this,'First Dialyzed Date')" maxlength=10 value="<%=objRS("FirstDialysis")%>" ID="Text5"></td>

					</tr>

					</table>
					<table ID="Table5">
					<tr></tr>
							<tr>
									<td bgcolor="#dbdbdb" width="24%"><font color="Purple">CAD</td>
									<td ><Select name=txtAngina ID="Select12">
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" or objRS("AnginaCAD")="Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>
						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Drug Treated Systemic Hypertension</td>
							<td width="55%"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%> ID="Radio15"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Symptomatic Cerebrovascular Disease</td>
							<td ><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio21"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Symptomatic Peripheral Vascular Disease</td>
							<td ><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio28"> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%> ID="Radio29"> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio30"> Unk</td>
						</tr>
						<tr></tr>

						<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio51"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio52"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio53"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select13">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>
					<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Abdominal Surgery</td>
							<td ><input type=radio name=txtPrevAbdSurg value="Yes" <% If objRS("PrevAbdSurg")="Yes" Then Response.Write "CHECKED"%> ID="Radio22"> Yes
								<input type=radio name=txtPrevAbdSurg value="No" <% If objRS("PrevAbdSurg")="No" Then Response.Write "CHECKED"%> ID="Radio23"> No
								<input type=radio name=txtPrevAbdSurg value="Unk" <% If objRS("PrevAbdSurg")="Unk" Then Response.Write "CHECKED"%> ID="Radio24"> Unk</td>
						</tr>
					    <tr><td ></td>
					        <td >Details:<br /><textarea rows=3 cols=30 name=txtPrevAbdSurgDetail ID="Textarea1"><%=objRS("PrevAbdSurgDetail")%></textarea></td>
							
						</tr>

						</table>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text8"></td>
						</tr>
						<tr></tr>
						<tr>	<td width="45%" bgcolor="#dbdbdb">Smoking History: Has Patient ever Smoked?</td>
								<td width="55%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio46"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio47"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio48"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=64 value="<%=objRS("SmokingHx")%>" ID="Text11"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=10 cols=85 name=txtOtherMed ID="Textarea2"><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Social Work Issues:</td>
							<td width="84%" ><textarea rows=2 cols=85 name=txtSWIssues ID="Textarea4"><%=objRS("SWIssues")%></textarea></td>
						</tr>
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Nutritional Issues:</td>
							<td width="84%" ><textarea rows=2 cols=85 name=txtNutritionIssues ID="Textarea5"><%=objRS("NutritionIssues")%></textarea></td>
						</tr>
					</table>



						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr></tr>
						<tr>
							<td width="20%"  bgcolor="#dbdbdb"><font color="Purple">ABO</td>
							<td width="30%" ><%=objRS("ABO")%></td>
							<td width="20%"  bgcolor="#dbdbdb"><font color="Purple">CPRA</td>
							<td width="30%"  ><input type=text name=txtCPRA maxlength=4 onBlur="checkNumeric(this,0,1000,'','','');"  size=5 value="<%=objRS("CPRA")%>" ID="Text4"></td>

						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Previous Pregnancies</td>
							<td ><Select name=txtPregnancies ID="Select14">
											<Option <% If objRS("Pregnancies")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Pregnancies")="No Pregnancy" Then Response.Write "Selected"%>>No Pregnancy
											<Option <% If objRS("Pregnancies")="1" Then Response.Write "Selected"%>>1
											<Option <% If objRS("Pregnancies")="2" Then Response.Write "Selected"%>>2
											<Option <% If objRS("Pregnancies")="3" Then Response.Write "Selected"%>>3
											<Option <% If objRS("Pregnancies")="4" Then Response.Write "Selected"%>>4
											<Option <% If objRS("Pregnancies")="5" Then Response.Write "Selected"%>>5
											<Option <% If objRS("Pregnancies")="More than 5" Then Response.Write "Selected"%>>More than 5
											<Option <% If objRS("Pregnancies")="N/A: Male" Then Response.Write "Selected"%>>N/A: Male
											<Option <% If objRS("Pregnancies")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select></td>
								<td></td>
								<td></td>
						</tr>
						<tr></tr>
					</table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table12">
							<tr>
								<td width="20%" bgcolor="#dbdbdb"><font color="Purple">Transfusion?</td>
								<td width="30%"><input type=radio name=txtTransfusion value=Yes <% If objRS("Transfusions")="Yes" Then Response.Write "CHECKED"%> ID="Radio1"> Yes
										<input type=radio name=txtTransfusion value=No <% If objRS("Transfusions")="No" Then Response.Write "CHECKED"%> ID="Radio2"> No
										<input type=radio name=txtTransfusion value=Unk <% If objRS("Transfusions")="Unk" Then Response.Write "CHECKED"%> ID="Radio3">Unk</td>
								<td width="20%" bgcolor="#dbdbdb">Number of pre-tx transfusions:</td>
								<td width="30%"><Select name=txt#Transfu ID="Select6">
											<Option <% If objRS("NumberTransfu")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("NumberTransfu")="1 - 5" Then Response.Write "Selected"%>>1 - 5
											<Option <% If objRS("NumberTransfu")="6 - 10" Then Response.Write "Selected"%>>6 - 10
											<Option <% If objRS("NumberTransfu")="> 10" Then Response.Write "Selected"%>>> 10
											<Option <% If objRS("NumberTransfu")="Unk" Then Response.Write "Selected"%>>Unk
											</Select></td>

							</tr>
							<tr></tr>
							<tr>
									<td bgcolor="#dbdbdb">GFR Score</td>
									<td><input type=text name=txtGFRScore onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("GFRScore")%>" ID="Text7">ml/min</td>
									<td></td>
									<td></td>
						    </tr>
							<tr></tr>	
							<tr>
							    <td bgcolor="#dbdbdb" >Has LKD? </td>
							    <td  ><input type=radio name=txtLRD value=Yes <% If objRS("HasLRD")="Yes" Then Response.Write "CHECKED"%>> Yes
							          <input type=radio name=txtLRD value=No <% If objRS("HasLRD")="No" Then Response.Write "CHECKED"%>> No</td>
							    <td></td>
							    <td></td>        
							</tr>	
					</Table>

					<p><Font color="#191995"  size=3><i>Eligibility</i></font>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table8">

						<tr>
							<td width="20%"  bgcolor="#dbdbdb">KDPI>85% Eligible</td>
					        <td><input type=radio name=txtECDEligible value=1 <% If objRS("ECDEligible")=True Then Response.Write "CHECKED"%> ID="Radio4"> Yes
					            <input type=radio name=txtECDEligible value=0 <% If objRS("ECDEligible")=False Then Response.Write "CHECKED"%> ID="Radio5"> No
					        </td>
					        <td><%if objRS("NotifyExpandForm") then%>
						Signed Expanded Donor Consent: Yes <font size=-2><i>(by <%=objRS("NotifyExpandFormBy")%>)</i></font>
						<%Else%>
						Signed Expanded Donor Consent: No
						<%end If%>
						</td>
					    </tr>
					    <tr></tr>
					    <tr>
							<td bgcolor="#dbdbdb">KDPI>50% Candidate</td>
					        <td><input type=radio name=txtKDPI50Candidate value=1 <% If objRS("KDPI50Candidate")=True Then Response.Write "CHECKED"%> ID="Radio8"> Yes
					            <input type=radio name=txtKDPI50Candidate value=0 <% If objRS("KDPI50Candidate")=False Then Response.Write "CHECKED"%> ID="Radio9"> No
					        </td>
					        <td><%if objRS("NotifyKDPI85KDonorForm") then%>
						Signed KDPI>85 Donor Consent: Yes <font size=-2><i>(by <%=objRS("NotifyKDPI85KDonorFormBy")%>)</i></font>
						<%Else%>
						Signed KDPI>85 Donor Consent: No
						<%end If%></td>
					    </tr>
					    <tr></tr>
					    <tr>
							<td width="20%"  bgcolor="#dbdbdb">Max KDPI for 0 mismatch</td>
					        <td>Local: <input type=text name=txtAcceptKDPI0MismatchLocal maxlength=10 size=5 value="<%=objRS("AcceptKDPI0MismatchLocal")%>" >% 
					            Import: <input type=text name=txtAcceptKDPI0MismatchImport maxlength=10 size=5 value="<%=objRS("AcceptKDPI0MismatchImport")%>" >% 
					        </td>
					        <td><%if objRS("NotifyHRiskDonorForm") then%>
						Signed High Risk Donor Consent: Yes <font size=-2><i>(by <%=objRS("NotifyHRiskDonorFormBy")%>)</i></font>
						<%Else%>
						Signed High Risk Donor Consent: No
						<%end If%></td>
					    </tr>
					    <tr></tr>
					    <tr>
							<td width="20%"  bgcolor="#dbdbdb">Max KDPI for non-0 mismatch</td>
					        <td>Local: <input type=text name=txtAcceptKDPInon0MismatchLocal maxlength=10 size=5 value="<%=objRS("AcceptKDPInon0MismatchLocal")%>" >% 
					            Import: <input type=text name=txtAcceptKDPInon0MismatchImport maxlength=10 size=5 value="<%=objRS("AcceptKDPInon0MismatchImport")%>" >% 
					        </td>
					         <td><%if objRS("NotifyA2KDonorForm") then%>
						Signed A2/A2B Donor Consent: Yes <font size=-2><i>(by <%=objRS("NotifyA2KDonorFormBy")%>)</i></font>
						<%Else%>
						Signed A2/A2B Donor Consent: No
						<%end If%></td>
					    </tr>
					    <tr></tr>
					   
					    <tr>
							<td  bgcolor="#dbdbdb">Surgical considerations:</td>
							<td colspan="2" ><textarea rows=2 cols=80 name=txtSpecConsider><%=objRS("SpecConsider")%></textarea></td>
						</tr>
					    </Table>
					    <%If FullAccess then%>
								<p><input type=submit name=btnSubmit value="Save" ID="Submit4">
				        				<Input Type="reset" Value="Reset" ID="Reset3" NAME="Reset1">
				        	<%End If%>
					     <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc", Oconn, 1, 3
						    
					   If not objRS1.EOF then %>
					    <p><Font color="#191995"  size=3><i>Donor Acceptance Criteria</i></font>

					    <hr color="#191995">
					    <Table border=1 cellpadding="0" cellspacing="0" width="70%">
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
							<option value="<%=objRS4("Status")%>" <% If objRS2("PatientStatus")=objRS4("Status") Then Response.Write "Selected"%> >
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
					   <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">
                        <tr>
                        <td  bgcolor="#dbdbdb">Conference Date</td>
								<td  ><input type=text name=txtCommittee onBlur="validate_date(this,'Date')" maxlength=10 size=10 value=<%=objRS1("Committee")%>></td>
					    <tr>
					    <td bgcolor="#dbdbdb">Decision</td>
								<td ><Select name=txtDecision >
											<Option <% If objRS1("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS1("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS1("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS1("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option <% If objRS1("Decision")="Delisted" Then Response.Write "Selected"%>>Delisted
											<Option <% If objRS1("Decision")="Status Changed" Then Response.Write "Selected"%>>Status Changed
											<Option <% If objRS1("Decision")="Status Unchanged" Then Response.Write "Selected"%>>Status Unchanged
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
					<br /><font face="Arial Black" size=-1>In addition, patient must meet the following criteria:</font>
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
					 <br /><font face="Arial Black" size=-1>In addition, patient must meet the following criteria:</font>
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
					<br /><font size=-1><input type=checkbox name="txtReasonWeight" value=1 <%if objRS1("ReasonWeight") then Response.Write "CHECKED"%>>BMI between 38 and 40
					<br /><font size=-1><input type=checkbox name="txtReasonAbdSurgery" value=1 <%if objRS1("ReasonAbdSurgery") then Response.Write "CHECKED"%>>Multiple prior abdominal surgeries
					<br /><font size=-1><input type=checkbox name="txtReasonOncology" value=1 <%if objRS1("ReasonOncology") then Response.Write "CHECKED"%>>History of malignancy within the window period for recurrence surveillance
					<br /><font size=-1><input type=checkbox name="txtReasonCardiac" value=1 <%if objRS1("ReasonCardiac") then Response.Write "CHECKED"%>>Significant cardiac disease
					<br /><font size=-1><input type=checkbox name="txtReasonVascular" value=1 <%if objRS1("ReasonVascular") then Response.Write "CHECKED"%>>Significant vascular disease including peripheral or cerebrovascular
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
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Required</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Routine</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Phase2</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Misc.</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							    <td bgcolor="#dbdbdb" width="2%" align="center">MD Reviewed</td>
								<td bgcolor="#dbdbdb" align="center">High light</td>
							</tr>
							<tr><td></td>
								<td align="center"><Select name=txtNewStudy ID="Select5">
											<Option>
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
											<Option>Chest CT
											<Option>Chest/Abdomen CT
											<Option>Chest/Abdomen/Pelvis CT
											<Option>CT
											<Option>CT KUB
											<Option>Colonoscopy
											<Option>EGD
											<Option>GI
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
											<Option>Mammogram
											<Option>Prostate Specific Antigen
											<Option>***IMMUNIZATION***
											<Option>PPD skin test
											<Option>Vaccinations
											<Option>Quantiferon - QFTB
											<Option>***CONSULTS***
											<Option>D&A Assessment
											<Option>Diabetic Care Center Consult
											<Option>Dermatology Consult
											<Option>Endocrine Consult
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
											<Option>***OTHER***
											<Option>ABO
											<Option>ABGs
											<Option>Barium Enema						
											<Option>Biopsy
											<Option>Brain MRI
											<Option>24CrCL/Total Protein
											<Option>Dexascan
											<Option>EUS
											<Option>Fitness/Exercise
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
								<td align="center"><input type=checkbox name=txtNewAtUW value=1 ID="Checkbox1"></td>
								<td align="center"><input type=checkbox name=txtNewRequired value=1 ID="Checkbox3"></td>
								<td align="center"><input type=checkbox name=txtNewRoutine value=1 ID="Checkbox4"></td>
								<td align="center"><input type=checkbox name=txtNewPhase2 value=1 ID="Checkbox5"></td>
								<td align="center"><input type=checkbox name=txtNewMiscellaneous value=1 ID="Checkbox6"></td>
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><textarea rows=4 cols=50 name=txtNewFindings></textarea></td>
                                <td align="center"><textarea rows=4 cols=20 name=txtNewMDReviews ID="Textarea7"></textarea></td>		
								<td></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox13"></td>
								<td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" ID="Select8">
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="CTAbdomen" or objRS4("Study")="CT Abdomen" or objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal MRI" Then Response.Write "Selected"%>>Abdominal MRI
											<Option <% If objRS4("Study")="Abdominal US" Then Response.Write "Selected"%>>Abdominal US
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Barium Enema" Then Response.Write "Selected"%>>Barium Enema
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Brain MRI" Then Response.Write "Selected"%>>Brain MRI
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Consult (Eastside Specialty Clinic)" Then Response.Write "Selected"%>>Cardiac Consult (Eastside Specialty Clinic)
											<Option <% If objRS4("Study")="Cardiac Consult (Edmonds)" Then Response.Write "Selected"%>>Cardiac Consult (Edmonds)
											<Option <% If objRS4("Study")="Cardiac MRI" Then Response.Write "Selected"%>>Cardiac MRI
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="Colon" or objRS4("Study")="Colonoscopy" Then Response.Write "Selected"%>>Colonoscopy
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT KUB" Then Response.Write "Selected"%>>CT KUB
											<Option <% If objRS4("Study")="CTChest" or objRS4("Study")="CT Chest" or objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="Chest/Abdomen CT" Then Response.Write "Selected"%>>Chest/Abdomen CT
											<Option <% If objRS4("Study")="Chest/Abdomen/Pelvis CT" Then Response.Write "Selected"%>>Chest/Abdomen/Pelvis CT
											<Option <% If objRS4("Study")="CTA" or objRS4("Study")="CT Aortogram" Then Response.Write "Selected"%>>CT Aortogram
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Diabetic Care Center Consult" Then Response.Write "Selected"%>>Diabetic Care Center Consult
											<Option <% If objRS4("Study")="Dialysis Center Report" Then Response.Write "Selected"%>>Dialysis Center Report
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Low Ext Artery" Then Response.Write "Selected"%>>Duplex Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="Endocrine Consult" Then Response.Write "Selected"%>>Endocrine Consult
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="Fitness/Exercise" Then Response.Write "Selected"%>>Fitness/Exercise
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="Neck CT" Then Response.Write "Selected"%>>Neck CT
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="Pelvis CT" Then Response.Write "Selected"%>>Pelvis CT
											<Option <% If objRS4("Study")="Pelvis MRI" Then Response.Write "Selected"%>>Pelvis MRI
											<Option <% If objRS4("Study")="Pelvis US" Then Response.Write "Selected"%>>Pelvis US
											<Option <% If objRS4("Study")="PET CT" Then Response.Write "Selected"%>>PET CT
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="Podiatry Consult" Then Response.Write "Selected"%>>Podiatry Consult
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre Transplant Consents" Then Response.Write "Selected"%>>Pre Transplant Consents
											<Option <% If objRS4("Study")="Procedure Note" Then Response.Write "Selected"%>>Procedure Note
											<Option <% If objRS4("Study")="Prostate Specific Antigen" Then Response.Write "Selected"%>>Prostate Specific Antigen
											<Option <% If objRS4("Study")="Psych" or objRS4("Study")="Psych Consult"  Then Response.Write "Selected"%>>Psych Consult											
											<Option <% If objRS4("Study")="Pulm Consult" or objRS4("Study")="Pulmonary Consult" Then Response.Write "Selected"%>>Pulmonary Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="PVR" Then Response.Write "Selected"%>>PVR
											<Option <% If objRS4("Study")="PVR&Uroflow" Then Response.Write "Selected"%>>PVR&Uroflow
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="Recent H&P" Then Response.Write "Selected"%>>Recent H&P
											<Option <% If objRS4("Study")="Recent Labs" Then Response.Write "Selected"%>>Recent Labs
											<Option <% If objRS4("Study")="Records Requested" Then Response.Write "Selected"%>>Records Requested
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Rheumatology Consult" Then Response.Write "Selected"%>>Rheumatology Consult
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Stop Smoking" Then Response.Write "Selected"%>>Stop Smoking
											<Option <% If objRS4("Study")="Stress ECHO" Then Response.Write "Selected"%>>Stress ECHO
											<Option <% If objRS4("Study")="Strict Adherence" Then Response.Write "Selected"%>>Strict Adherence
											<Option <% If objRS4("Study")="Thyroid Function test" Then Response.Write "Selected"%>>Thyroid Function test
											<Option <% If objRS4("Study")="Thyroid Sestamibi" Then Response.Write "Selected"%>>Thyroid Sestamibi
											<Option <% If objRS4("Study")="Thyroid US" Then Response.Write "Selected"%>>Thyroid US
											<Option <% If objRS4("Study")="Tx Caregiver Requirement" Then Response.Write "Selected"%>>Tx Caregiver Requirement
											<Option <% If objRS4("Study")="Tx Nephrology Visit" Then Response.Write "Selected"%>>Tx Nephrology Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit" Then Response.Write "Selected"%>>Tx Surgeon Visit
											<Option <% If objRS4("Study")="Tx Surgeon Visit (8th floor)" Then Response.Write "Selected"%>>Tx Surgeon Visit (8th floor)
											<Option <% If objRS4("Study")="Tx Team Visit" Then Response.Write "Selected"%>>Tx Team Visit
											<Option <% If objRS4("Study")="Tx Team Visit (8th floor)" Then Response.Write "Selected"%>>Tx Team Visit (8th floor)
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="Vaccination Records" Then Response.Write "Selected"%>>Vaccination Records
											<Option <% If objRS4("Study")="Vascular Consult" Then Response.Write "Selected"%>>Vascular Consult
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>" ID="Text9"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox2"></td>
								<td align="center"><input type=checkbox name="txtRequired<%=objRS4("StudyID")%>" value=1 <% If objRS4("Required") Then Response.Write "CHECKED"%> ID="Checkbox7"></td>
								<td align="center"><input type=checkbox name="txtRoutine<%=objRS4("StudyID")%>" value=1 <% If objRS4("Routine") Then Response.Write "CHECKED"%> ID="Checkbox8"></td>
								<td align="center"><input type=checkbox name="txtPhase2<%=objRS4("StudyID")%>" value=1 <% If objRS4("Phase2") Then Response.Write "CHECKED"%> ID="Checkbox9"></td>
								<td align="center"><input type=checkbox name="txtMiscellaneous<%=objRS4("StudyID")%>" value=1 <% If objRS4("Miscellaneous") Then Response.Write "CHECKED"%> ID="Checkbox10"></td>
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td align="center"><textarea <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio" or objRS4("Study")="Urology Consult"  or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult" then Response.Write "rows=14" else Response.Write "rows=4" %> cols=50 name="txtFindings<%=objRS4("StudyID")%>"><%=objRS4("Findings")%></textarea></td>
                               <td align="center"><textarea  <%if objRS4("Highlighted") then Response.Write " style='background-color:yellow'" %> <%if objRS4("Study")="Cardiac Stress" or objRS4("Study")="ECHO" or objRS4("Study")="Cardiac Consult" or objRS4("Study")="Cardiac MRI" or objRS4("Study")="Stress ECHO" or objRS4("Study")="Coronary Angio" or objRS4("Study")="Urology Consult" or objRS4("Study")="Renal US" or objRS4("Study")="Dietary" or objRS4("Study")="Psych Consult"   then Response.Write "rows=14" else Response.Write "rows=4" %> cols=20 name="txtMDReviews<%=objRS4("StudyID")%>" ID="Textarea6" ><%=objRS4("MDReviews")%></textarea></td>
                                <td align="center"><input type=checkbox name="txthighlighted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Highlighted") Then Response.Write "CHECKED"%> ><br /></td>			
								
							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>

					<%
						objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
					<hr>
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
						    <td></td>
						    <td><form target="report"  action="../reports/LetterKPLabs.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay ID="Form7">
					<input type=submit name=btnSubmit value="Labs to Referring Provider" ID="Submit6"></form></td>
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


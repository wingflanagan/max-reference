<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (txtRefID.selectedIndex == 0) {alert('The Referrel Date is empty');txtRefID.focus(); return false;};
		}
		}


		function formvalidationdonor(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtOpDate,"The Operation Date is empty")==false) {txtOpDate.focus(); return false;};

		}
		}
		function formvalidationdonoradd(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtNewAdmitDate,"The Admit Date is empty")==false) {txtNewAdmitDate.focus(); return false;};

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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd4
					Dim objCmd5
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim ObjRS4
					Dim ObjRS3
					Dim objCmd3
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim Counter
					Dim UserRS
					Dim FullAccess
					Dim conn_mind,conn_mindh
					Dim oRS1,rs,MRN,cellTxtAddr,maxTxID,msg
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
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					MRN = "U"&Replace(objRS2("HospitalNum"),"-","")
					%>
			<tr>

				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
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

' *******************************************************************************************************
' * Step1: If Other type of patient
' *******************************************************************************************************
		'If objRS2("PatientType")="Other" or objRS2("PatientType")="Outside Tx" Then
				'Response.Write("<p>No Transplant data for this type of patient</p>")

' *******************************************************************************************************
' * Step2: If Donor type of patient
' *******************************************************************************************************
		If objRS2("PatientType")="Donor" Then

				Response.Write "NOT AVAILABLE"


' *******************************************************************************************************
' * Step3: Update Referral status in WorkupLung table of each referral for the patient
' *******************************************************************************************************
	Else
				Set objCmd = Server.CreateObject("ADODB.command")
				Set objParm = Server.CreateObject("ADODB.Parameter")
				Set objRS = Server.CreateObject("ADODB.recordset")

				Set objCmd.ActiveConnection = oConn
				objCmd.CommandText = "qLungUpdateStatus"
				objCmd.CommandType = adCmdStoredProc

				objParm.Name = "ID"
				objParm.Type = adInteger
				objParm.Direction = adParamInput
				objParm.Value = Request.QueryString("ID")
				objCmd.Parameters.Append objParm

				Set objRS = objCmd.Execute

				adCmdText = 1



				Do While not objRS.EOF
					strSQL3 = "Select * from qLungWUWaitlist Where ReferralID =" & objRS("ReferralID") &" order by StartDate desc"
				Set objRS3 = Server.CreateObject("ADODB.Recordset")
				objRS3.Open strSQL3, Oconn, 1, 3

' *******************************************************************************************************
' *  Update transplant table with a failure date if the event graft loss occured
' *******************************************************************************************************


		If Len(objRS("LungType"))>0 then
				strSQL4 = "Select * from Events Where PatientID =" & Request.QueryString ("ID") &" and Type='Lung graft loss' and EventDate>'"&objRS("TxDate")&"' "
				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				objRS4.Open strSQL4, Oconn, 1, 3

				If objRS4.EOF then
					strSQL5 = "UPDATE LungTransplants set Failure= Null Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing
				Else
					strSQL5 = "UPDATE LungTransplants set Failure= '"&objRS4("EventDate")&"' Where TxID =" & objRS("TxID") &" "
					'Create the command object
					Set objCmd5 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd5.ActiveConnection = oConn
					objCmd5.CommandText = strSQL5
					objCmd5.CommandType = adCmdText

					'Execute the command
					'objCmd5.Execute

					'Close and dereference database objects
					Set objCmd5 = Nothing

				End If

					objRS4.Close
					Set objRS4 = Nothing
		End If
					If not Len(objRS("DeathDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Died'"
					ElseIf 	objRS("Decision")="Denied"  or not Len(objRS("Transferred"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Inactive'"
					ElseIf 	not Len(objRS("Failure"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Graft Failure'"
					ElseIf not Len(objRS("TxDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Transplanted'"
					ElseIf not objRS3.EOF and not Len(objRS3("StopDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
					ElseIf not objRS3.EOF and not Len(objRS3("StartDate"))=0 Then
						strSQL = "UPDATE WorkupLung SET Status = 'Activated'"
					Else
						strSQL = "UPDATE WorkupLung SET Status = 'In Workup'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID =" & objRS("ReferralID") &" "
					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strSQL
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
				objRS3.Close
				Set objRS3 = Nothing


				objRS.MoveNext
				Loop


				objRS.Close
				Set objRS = Nothing
				Set objParm = Nothing
				Set objCmd = Nothing
' *******************************************************************************************************
' * Step2: Display the tx list of a selected patient from scrollbar
' *******************************************************************************************************
				If Request.Form("Action") = "Add Transplant" Then
					Set objRS3 = oConn.Execute("SELECT Fax FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "' AND Fax like '%@%'")
					If Not objRS3.EOF Then cellTxtAddr = "," & objRS3(0)
					objRS3.Close
					Set objRS3 = Nothing

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qLungPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.form("txtRefID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

						adCmdText = 1
						'Start building the SQL string

						strInsert = "Insert into LungTransplants (PatientID, ReferralID, TxDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", " &CStr(Request.Form("txtRefID")) & ", '"&CStr(Request.Form("txtTxDate"))& "' "
					If not objRS.EOF then
						'Add the value if present
						If Len(objRS("cmHeight"))>0 Then
						strInsert = strInsert & ", TxHeight"
						strValues = strValues &", "& objRS("cmHeight")
						End If

						If Len(objRS("kgWeight"))>0 Then
						strInsert = strInsert & ", TxWeight"
						strValues = strValues &", "& objRS("kgWeight")
						End If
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

						Set rs = oConn.Execute("SELECT max(TxID) FROM LungTransplants")
						maxTxID = rs(0)
						rs.Close
						Set rs = Nothing
						Set rs = oConn.Execute("SELECT TxDate FROM LungTransplants WHERE TxID = " & maxTxID)
						If Not rs.EOF Then
						  msg = objRS("LastName")&", "&objRS("FirstName")&" U"&Replace(objRS("HospitalNum"),"-","")&" received a lung transplant on "&rs("TxDate")&".  Remove patient from UNOS and UW waiting lists."
						  sendMail Session("user_id")&"@uw.edu","tx_id@uw.edu",Session("user_id")&"@uw.edu","MAX: Recent Transplant",msg
						  If objRS("Via") <> "VA" Then
							msg = objRS("LastName")&", "&objRS("FirstName")&" U"&Replace(objRS("HospitalNum"),"-","")&" received a lung transplant on "&rs("TxDate")&"."&_
							"<br><br>Please check copays/pa requirement/specialty pharmacy requirements for the following medications:"&_
							"<br><br>valganciclovir 450mg #60 / 30"&_
							"<br><br>tacrolimus 1mg #240 / 30"&_
							"<br><br>mycophenolate mofetil 500 mg tablets #120 / 30"&_
							"<br><br>posaconazole 100mg #90 / 30"&_
							"<br><br>Thank you!"
							sendMail Session("user_id")&"@uw.edu","ptassts@uw.edu","birvine@uw.edu,gipson@uw.edu,edlease@uw.edu,uwlungtx@uw.edu,khoffman@uw.edu,wagnera@uw.edu","MAX: Insurance Assessment",msg
						  End If
						End If
						rs.Close
						Set rs = Nothing

						'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LungPatientStatus = 'Post Lung Transplant'"
					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "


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

						Dim maxnum
						'Get autonumber field value of record just inserted
						strSQL="SELECT Max(TxID) AS maxnum FROM LungTransplants"
						Set objRS3 = oConn.Execute(strSQL)
						maxnum = objRS3("maxnum").Value

						adCmdText = 1


                        'If EBVIgG of recipient is Negative add to ID	ReviewEBV table
					    If Len(GetLab("EBVIGG","71"))>0 then

					        If InStr(GetLab("EBVIGG","71"),"Negative")>0 then
					             'Check if this labsDate is already added in IDReviewEBV table
			                        Set objRS3 =  Server.CreateObject("ADODB.Recordset")
			                        objRS3.Open "Select * from IDReviewEBV where TxID = '"&CStr(maxnum)&"' and PatientID="&Request.QueryString("ID")&"   ", oConn, 1, 3

                                    If objRS3.EOF then

		                            'Insert next due labs record
                                    strInsert = "Insert into IDReviewEBV (PatientID, TxID,  Organ, NextDueDate"
                                    strValues = "Values (" &CStr(Request.QueryString("ID")) & ",'"&CStr(maxnum)&"', 'Lung', '" &CDate(Request.Form("txtTxDate"))+14&"' "

                                    strInsert = strInsert & ", Removed"
                                    strValues = strValues &", '0' "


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
                                    objRS3.Close
			                        Set objRS3 = Nothing
					        End If

					    End If




		'Insert a procedure in OtherProc table
						strInsert = "Insert into OtherProc (PatientID, ServiceDate, Location, InOut"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '"&CStr(Request.Form("txtTxDate"))& "', 'UWMC', 'In' "
					If not objRS.EOF then
						'Add the value if present
						strInsert = strInsert & ", PrimDx"
						strValues = strValues &", '"& objRS("PrimDx")&" "&objRS("PrimDxSpecify")&"'"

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


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					End If
' *******************************************************************************************************
' * Step4: Display the tx list
' *******************************************************************************************************

					'Verify user access rights

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("LungFullAccess")
					UserRS.Close
					Set UserRS=Nothing


					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qLungOnlyTx"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute%>

					<p>Select a Transplant Date for corresponding Transplant information</p>
							<Table border=1 >
							<th  bgcolor="#dbdbdb" align="center">Transplant Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Referral Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Organ Type</th>
							<th bgcolor="#dbdbdb" align="center">RN</th>
							<th bgcolor="#dbdbdb" align="center">Referral Status</th>
							<th bgcolor="#dbdbdb" align="center">Admit Date</th>

					<%If FullAccess then%>
							<TR>
							<form onsubmit="return formvalidation(this)" action="transplant.asp?Referral=<%=Request.Form ("txtRefID")%>&ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
							<input type="hidden" name="Action" value="Add Transplant">
							<TD align="center"><input type=text name="txtTxDate" onBlur="validate_date(this,'TxDate')" maxlength=10 size=10></TD>
							<TD colspan="3" align="center">
							<select name=txtRefID>
							<option></option>
							<%
							Set objRS4 = oConn.Execute("Select ReferralDate, ReferralID, Organ from WorkupLung where PatientID = " & Request.QueryString("ID") & " AND Status != 'Inactive' ORDER BY ReferralDate desc")
							Do While Not objRS4.EOF
								Set rs = oConn.Execute("SELECT PatientID FROM PreTxLungClinical WHERE ReferralID = " & objRS4("ReferralID"))
								If rs.EOF Then
									oConn.Execute("INSERT INTO PreTxLungClinical (PatientID,ReferralID) VALUES (" & Request.QueryString("ID") & "," & objRS4("ReferralID") & ")")
								End If
								rs.Close
								Set rs = Nothing%>
								<option value="<%=objRS4("ReferralID")%>" >
								<%=objRS4("ReferralDate")&" for "&objRS4("Organ")%></option>
								<%objRS4.MoveNext
							Loop
							objRS4.Close
							Set objRS4 = Nothing
							%>
							</select>
							</TD>
							<TD colspan="2" align="center"><Input type="submit" name=btnSubmit value="Add Transplant"></TD>
							</TR>
					<%End If

					Do While not objRS.EOF%>
						<TR>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>lung/default.aspx?tab=tx&page=vbs/lung/transplant/logistic.asp&Referral=<%=objRS("ReferralID")%>&ID=<%=objRS("PatientID")%>&Tx=<%=objRS("TxID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("TxDate")%></a></TD>
						<TD align="center"><%=objRS("ReferralDate")%> &nbsp; </TD>
						<TD align="center"><%=objRS("Organ")%> &nbsp; </TD>
						<TD align="center"><%=Left(objRS("EmployFName"),1)&""&objRS("EmployMInitial")&""&Left(objRS("EmployLName"),1)%> &nbsp; </TD>
						<TD align="center"><%=objRS("Status")%> &nbsp; </TD>
						<TD align="center"><%=objRS("AdmitDate")%> &nbsp; </TD>
						</TR>
						<%objRS.MoveNext
					Loop%>
					</table>
					<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
		End If


            Function GetLab(mcode,labnum)
					Dim mySql,resultu,resulth,resulte,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt

            		mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r left join lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            		" ORDER BY b.collect_dttm desc"
            		Set rs = conn_mind.Execute(mySql)
            		If Not rs.EOF Then
                		labuDt = CDate(rs("collect_dttm"))
                		If Len(rs("result")) > 0 Then
                			resultu = rs("result")
                		Else
                			resultu = rs("lab_result_txt")
                		End If
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_mindh.Execute(mySql)
            		If Not rs.EOF Then
                		labhDt = CDate(rs("collect_dttm"))
                		If Len(rs("result")) > 0 Then
                			resulth = rs("result")
                		Else
                			resulth = rs("lab_result_txt")
                		End If
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = oConn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " &Request.QueryString ("ID")& _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rs.EOF Then
                		labeDt = CDate(rs(0))
                		resulte = rs(1)
                	End If
            		rs.Close
					Set rs = Nothing

            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLab = labuDt & "</td><td>" & resultu
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLab = labhDt & "</td><td>" & resulth
            		ElseIf Len(resulte) > 0 Then
            			GetLab = labeDt & "</td><td>" & resulte
            		Else
            			GetLab = "&nbsp</td><td>&nbsp"
            		End If
				End Function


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
					</td>
			</tr>
		</table>
	</body>

</html>


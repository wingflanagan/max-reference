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
	<%              
	                
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					dim InductionDate
					Dim strSQL
					Dim categories
					Dim strSQL1
					Dim objRSRound
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim UserRS
					Dim rs
					Dim immunoName
	                Dim note
	                Dim MRN
	                Dim conn_mind
	                Dim sql
	                Dim rsm
	                Dim labDt
	                Dim strSQL12
	                Dim labPanel
	                Dim patno
	                Dim objRS12
					Dim FullAccess
					Dim UserRS1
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
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
						
					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
					
					
					'Verify user access rights
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					Set UserRS1=Server.CreateObject("ADODB.recordset")
			        Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
			        
			        dim NCEmail
					NCEmail = ""
					
				
					Set objRS12 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL12 = "Select Email  from qNurseEmail Where PatientID =" & Request.QueryString("ID") &" and Status<>'Inactive'    "
					'Open the recordset getting the patient details
					objRS12.Open strSQL12, oConn,1 , 3
					If objRS12.RecordCount=1 then
					NCEmail = objRS12("Email")
					
					Else
					Do While not objRS12.EOF 
					NCEmail = NCEmail & objRS12("Email")&";"
					
					objRS12.MoveNext
					loop
					End If
					objRS12.Close
					Set objRS12 = Nothing
                    
					%>
	<body bgcolor=white>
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
					<hr>
					
				<%
                   
	
					Set objRSRound = Server.CreateObject("ADODB.Recordset")
					objRSRound.Open "Select * From RoundVisits Where  RoundID="&Request.QueryString("RID")&" " , oConn, 1, 3
					
				
				
				If Request.Form("btnSubmit") = "SEND" Then


                    adCmdText = 1

			        	'Start building the SQL string to update  table
						strSQL = "UPDATE RoundVisits SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
                       	strSQL = strSQL & ", ImmunoAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
                        strSQL = strSQL & ", ImmunoAuthenticatedDate = '"&Now()&"'"
                        
                        strSQL = strSQL & ", ImmunoUpdates = " &Cint(Request.Form("txtImmunoUpdates") + 1)
                    

					'Set the Where clause
					strSQL = strSQL & " Where (RoundID =" &Request.QueryString("RID")&") "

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
					objRS.Open "Select ImmunoUpdates From RoundVisits Where RoundID="&Request.QueryString("RID")&" " , oConn, 1, 3
			
					
					patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("RID")&"_"&objRS("ImmunoUpdates")

                    objRS.Close
		            Set objRS = Nothing
		            
	         note = "<html>"
             If Request.Form("txtImmunoUpdates")>=1 then note ="<br><font color=red><b>DOCUMENT MODIFIED. DISREGARD PRIOR VERSION(S).</b></font>"
              
            note = note &Request.Form("txtNote")
            
			response.write note
			saveNote Mid(patno,1,8),note,"INTERDISC^flex","Transplant Services",objRSRound("RoundDate"),"","","","","",""
				 
	 elseif Request.Form("btnSubmit") = "Save and Authenticate" or (Len(objRSRound("ImmunoAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0) then 
	
	If Request.Form("btnSubmit") = "Save and Authenticate" Then
	
	        'Set required variables
					adCmdText = 1
										
					'Start building the SQL string to update  table
					strSQL = "UPDATE RoundVisits SET "

					'Add the value to the SQL string
					
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", RoundDate = '"& Cstr(Request.Form("txtRoundDate")) & "'"
					strSQL = strSQL & ", ImmunoIntro = '"& Cstr(newstr(Request.Form("txtImmunoIntro")))&"'"
				    strSQL = strSQL & ", ImmunoFindings = '"& Cstr(newstr(Request.Form("txtImmunoFindings")))&"'"
				    strSQL = strSQL & ", ImmunoCommunication = '"& Cstr(newstr(Request.Form("txtImmunoCommunication")))&"'"
				    If Request.Form("chkImmunoChange")="Yes" Then
						strSQL = strSQL & ", ImmunoChange = 'Yes'"
				    elseif Request.Form("chkImmunoChange")="No" Then
						strSQL = strSQL & ", ImmunoChange = 'No'"
					Else
					    strSQL = strSQL & ", ImmunoChange = ''"
					End If
				    If Request.Form("chkImmunoAdequate")="Yes" Then
						strSQL = strSQL & ", ImmunoAdequate = 'Yes'"
				    ElseIf Request.Form("chkImmunoAdequate")="No" Then
						strSQL = strSQL & ", ImmunoAdequate = 'No'"
					Else
						strSQL = strSQL & ", ImmunoAdequate = ''"
				    End If		
				    
				    		
					'Set the Where clause
					strSQL = strSQL & " Where RoundID ='" & Request.Form("txtRoundID")&"' "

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
			    	objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
				
					Do While not objRS1.EOF
					strSQL = "UPDATE Immunosup SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"

				
				If Len(Request.Form("txtStopDateIm"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDateIm"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				If Len(Request.Form("txtComment"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("ImmunoID"))))&"'"
				strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				
				'Set the Where clause
				strSQL = strSQL & " Where (ImmunoID =" & objRS1("ImmunoID")&") "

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
				
				If Len(Request.Form("txtNewSteroidStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Steroid' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewSteroidStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidImmuno"))&"' "

					If Len(Request.Form("txtNewSteroidDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDose"))&"' "
					End If

					If Request.Form("chkNewSteroidInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewSteroidDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDays"))&"' "
					End If

					If Len(Request.Form("txtNewSteroidFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidFrequency"))&"' "
					End If

					If Request.Form("chkNewSteroidMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewSteroidAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewSteroidPeriod")&"' "
					
					If Len(Request.Form("txtNewSteroidComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSteroidComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewTCellStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'TCell Inhibitor' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewTCellStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellImmuno"))&"' "

					If Len(Request.Form("txtNewTCellDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellDose"))&"' "
					End If

					If Request.Form("chkNewTCellInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewTCellDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellDays"))&"' "
					End If

					If Len(Request.Form("txtNewTCellFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellFrequency"))&"' "
					End If

					If Request.Form("chkNewTCellMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewTCellAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewTCellPeriod")&"' "
					
					If Len(Request.Form("txtNewTCellComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTCellComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewAntimetStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antimetabolite' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewAntimetStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetImmuno"))&"' "

					If Len(Request.Form("txtNewAntimetDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetDose"))&"' "
					End If

					If Request.Form("chkNewAntimetInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntimetDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetDays"))&"' "
					End If

					If Len(Request.Form("txtNewAntimetFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetFrequency"))&"' "
					End If

					If Request.Form("chkNewAntimetMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewAntimetAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewAntimetPeriod")&"' "
					
					If Len(Request.Form("txtNewAntimetComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntimetComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewAntibodyStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibody' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewAntibodyStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyImmuno"))&"' "

					If Len(Request.Form("txtNewAntibodyDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDose"))&"' "
					End If

					If Request.Form("chkNewAntibodyInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntibodyDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDays"))&"' "
					End If

					If Len(Request.Form("txtNewAntibodyFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyFrequency"))&"' "
					End If

					If Request.Form("chkNewAntibodyMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewAntibodyAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewAntibodyPeriod")&"' "
					
					If Len(Request.Form("txtNewAntibodyComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntibodyComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
				If Len(Request.Form("txtNewDiureticStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Diuretic' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewDiureticStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticImmuno"))&"' "

					If Len(Request.Form("txtNewDiureticDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDose"))&"' "
					End If

					If Request.Form("chkNewDiureticInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewDiureticDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDays"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticFrequency"))&"' "
					End If

					If Request.Form("chkNewDiureticMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewDiureticAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewDiureticPeriod")&"' "
					
					If Len(Request.Form("txtNewDiureticComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDiureticComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
				If Len(Request.Form("txtNewCytoStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cytokine Inhibitor' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewCytoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoImmuno"))&"' "

					If Len(Request.Form("txtNewCytoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoDose"))&"' "
					End If

					If Request.Form("chkNewCytoInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewCytoDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoDays"))&"' "
					End If

					If Len(Request.Form("txtNewCytoFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoFrequency"))&"' "
					End If

					If Request.Form("chkNewCytoMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewCytoAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewCytoPeriod")&"' "
					
					If Len(Request.Form("txtNewCytoComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCytoComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
					
						
	%>
	<%end if         

				Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * From RoundVisits Where  RoundID="&Request.QueryString("RID")&" " , oConn, 1, 3
						
' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected recipient from scroll bar
' *******************************************************************************************************

%>

            <form action="ImmunoManagmt.asp?ID=<%=Request.QueryString("ID")%>&RID=<%=Request.QueryString("RID")%>&IPID=<%=Request.QueryString("IPID")%>" method=post name=frmDisplay ID="Form1">
		<%if Len(objRS("ImmunoAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0 then%>
			         Authenticated by <%=objRS("ImmunoAuthenticatedBy")%> on <%=objRS("ImmunoAuthenticatedDate")%>
			         <a  href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes in Mindscape</a>
			         <%If objRS("ImmunoAuthenticatedBy")= UserRS("UserName") then %>
			         <input type=submit name="Action" value="Change" ID="Submit13">
			         <%end If%>
	   <%else %>
		<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
	   <%end if %>
		<br><br>
                    <%
                    
                 note = "<html>"
                 
				note = note & "<br>"&objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")&" DOB: "&objRS2("DOB")
				note = note & "<br>UWMC Transplant - Inpt Record"
				note = note & "<br>Service Date: "&objRS("RoundDate")
				If Len(objRS("ImmunoAuthenticatedDate"))>0  then
				note = note & "<br>MAX Clinic Note authenticated by "&objRS("ImmunoAuthenticatedBy")&", on "&objRS("ImmunoAuthenticatedDate")
				Else
				note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", on "&Date&" "&Time
				End If
				
                note = note & "<br><br><br><b><font size=+1>Department of Surgery Immunosuppression Management Note</font></b><br>"
                
                note = note & "<br><br><b>Sercice Date: </b>"&objRS("RoundDate")
                note = note &"<br>"&objRS("ImmunoIntro")
                                
               
				note = note &"<br>"		
                getLabs()
                
               
                             
                Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate <= '"&objRS("RoundDate")&"') and Induction = 1 order by StartDate " , oConn, 1, 3
		        If Not objRS1.EOF then 
		        note = note & "<br><br><b>Past Immunosuppressant Induction Meds:</b>"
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
					     objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate <='"&objRS("RoundDate")&"') and Induction = 1 order by Immuno desc, StartDate" , oConn, 1, 3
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
                
               
                
                         note = note & "<br><br><b>Any significant findings notes as follows:</b>"
                         If objRS("ImmunoAdequate")="Yes" then
                         note = note &"<br>Patient is adequately suppressed. "
                         Elseif objRS("ImmunoAdequate")="No" then
                         note = note &"<br>Patient is unadequately suppressed. "
                         End If
                         If objRS("ImmunoChange")="Yes" then
                         note = note &"<br>Changes to be made as follows: "
                         Elseif objRS("ImmunoChange")="No" then
                         note = note &"<br>No changes made. "
                         End If
                         note = note &"<br>"&objRS("ImmunoFindings")
                        
                        Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and StartDate<='"&objRS("RoundDate")&"'  and (StopDate >='"&objRS("RoundDate")&"' or StopDate Is null) order by StartDate" , oConn, 1, 3

                        note = note &"<br>"
						note = note &"<br> <b>The current immunosuppression medications are: </b>"
						Do While Not objRS5.EOF
						    if objRS5("Immuno")="Tac" then
						    note = note &"<br>Starting "&objRS5("StartDate")&": Tacrolimus at "&objRS5("Dose")&" "&objRS5("Frequency")
						    else
						    note = note &"<br>Starting "&objRS5("StartDate")&": "&objRS5("Immuno")&" at "&objRS5("Dose")&" "&objRS5("Frequency")
						    End If
						    If Len(objRS5("Comment"))>0 then
						    note = note &" - "&objRS5("Comment") 
						    End If
						    objRS5.MoveNext
						Loop

					objRS5.Close
					Set objRS5 = Nothing        
                						
										
				            note = note &"<br><br><br><b>Signature Line</b>"
							If Len(objRS("ImmunoAuthenticatedDate"))>0  then
				            note = note &"<br>Electronically Reviewed/Signed On: "&objRS("ImmunoAuthenticatedDate")
							note = note &"<br>________________________________________________"
							note = note &"<br>By "&objRS("ImmunoAuthenticatedBy")
							Else
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							End If
							note = note &"<br>Transplant Service<br>Box 356174<br>Seattle, WA"
				            note = note &"</html>"		
							Response.Write note%>
							
			                
			                <input type="hidden" name="txtNote" value="<%=note%>" >
			                <input type="hidden" name="txtRoundDate" value="<%=objRS("RoundDate")%>" >
			                <input type="hidden" name="txtImmunoUpdates" value="<%=objRS("ImmunoUpdates")%>" >
	                        </form>
	                        
	                        
						
			<%'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
	
	
	else   
	
	    If Request.Form("Action") = "Update" Then


					'Set required variables
					adCmdText = 1
										
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RoundVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", RoundDate = '"& Cstr(Request.Form("txtRoundDate")) & "'"
				    strSQL = strSQL & ", ImmunoIntro = '"& Cstr(newstr(Request.Form("txtImmunoIntro")))&"'"
				    strSQL = strSQL & ", ImmunoFindings = '"& Cstr(newstr(Request.Form("txtImmunoFindings")))&"'"
				    strSQL = strSQL & ", ImmunoCommunication = '"& Cstr(newstr(Request.Form("txtImmunoCommunication")))&"'"
				    If Request.Form("chkImmunoChange")="Yes" Then
						strSQL = strSQL & ", ImmunoChange = 'Yes'"
				    elseif Request.Form("chkImmunoChange")="No" Then
						strSQL = strSQL & ", ImmunoChange = 'No'"
					Else
					    strSQL = strSQL & ", ImmunoChange = ''"
					End If
				    If Request.Form("chkImmunoAdequate")="Yes" Then
						strSQL = strSQL & ", ImmunoAdequate = 'Yes'"
				    ElseIf Request.Form("chkImmunoAdequate")="No" Then
						strSQL = strSQL & ", ImmunoAdequate = 'No'"
					Else
					    strSQL = strSQL & ", ImmunoAdequate = ''"
					End If
				   			
					'Set the Where clause
					strSQL = strSQL & " Where RoundID ='" & Request.Form("txtRoundID")&"' "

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
					
					'Send Communication
					
		If Request.Form("btnSubmit") = "Send Email Communication" and Len(Request.Form("txtImmunoCommunication"))>0 Then
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RoundVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "ImmunoCommunicationDate = '"& Cstr(Date) & "'"
					
								
					'Set the Where clause
					strSQL = strSQL & " Where RoundID ='" & Request.Form("txtRoundID")&"' "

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
					
					'Start building the SQL string
						strInsert = "Insert into Communication (PatientID "
						strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

						strInsert = strInsert & ", ComDate"
						strValues = strValues &", '"&Date() & "' "
					
						strInsert = strInsert & ", EmployeeID"
						strValues = strValues &", '"& Cstr(UserRS1("EmployeeID")) & "' "
				
						strInsert = strInsert & ", Type"
						strValues = strValues &", 'Medical Info' "
					
					
						strInsert = strInsert & ", Message"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtImmunoCommunication")))&"' "
					

						'Create the command object
						Set objCmd1 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd1.ActiveConnection = oConn
						objCmd1.CommandText = strInsert &") "& strValues &")"
						objCmd1.CommandType = adCmdText

						'Execute the command
						objCmd1.Execute

						'Close and dereference database objects
						Set objCmd1 = Nothing
						
						
						    Dim myMail
							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX "

							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update

							myMail.TextBody=" Inpatient rounding information on patient "&objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&": "&Request.Form("txtImmunoCommunication")

							
							  myMail.To= NCEmail
							

							myMail.Send
							set myMail=nothing

						
					
					End If
					
					'Save Immuno Changes
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			    	objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3
				
					Do While not objRS1.EOF
					strSQL = "UPDATE Immunosup SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"

				
				If Len(Request.Form("txtStopDateIm"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDateIm"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If

				If Len(Request.Form("txtComment"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("ImmunoID"))))&"'"
				strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				End If
				
				'Set the Where clause
				strSQL = strSQL & " Where (ImmunoID =" & objRS1("ImmunoID")&") "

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
				
				If Len(Request.Form("txtNewSteroidStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Steroid' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewSteroidStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidImmuno"))&"' "

					If Len(Request.Form("txtNewSteroidDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDose"))&"' "
					End If

					If Request.Form("chkNewSteroidInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewSteroidDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidDays"))&"' "
					End If

					If Len(Request.Form("txtNewSteroidFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidFrequency"))&"' "
					End If

					If Request.Form("chkNewSteroidMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewSteroidAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewSteroidPeriod")&"' "
					
					If Len(Request.Form("txtNewSteroidComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewSteroidComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewTCellStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'TCell Inhibitor' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewTCellStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellImmuno"))&"' "

					If Len(Request.Form("txtNewTCellDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellDose"))&"' "
					End If

					If Request.Form("chkNewTCellInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewTCellDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellDays"))&"' "
					End If

					If Len(Request.Form("txtNewTCellFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellFrequency"))&"' "
					End If

					If Request.Form("chkNewTCellMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewTCellAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewTCellPeriod")&"' "
					
					If Len(Request.Form("txtNewTCellComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTCellComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewAntimetStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antimetabolite' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewAntimetStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetImmuno"))&"' "

					If Len(Request.Form("txtNewAntimetDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetDose"))&"' "
					End If

					If Request.Form("chkNewAntimetInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntimetDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetDays"))&"' "
					End If

					If Len(Request.Form("txtNewAntimetFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetFrequency"))&"' "
					End If

					If Request.Form("chkNewAntimetMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewAntimetAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewAntimetPeriod")&"' "
					
					If Len(Request.Form("txtNewAntimetComment"))>0 then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntimetComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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

				If Len(Request.Form("txtNewAntibodyStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antibody' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewAntibodyStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyImmuno"))&"' "

					If Len(Request.Form("txtNewAntibodyDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDose"))&"' "
					End If

					If Request.Form("chkNewAntibodyInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntibodyDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyDays"))&"' "
					End If

					If Len(Request.Form("txtNewAntibodyFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyFrequency"))&"' "
					End If

					If Request.Form("chkNewAntibodyMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewAntibodyAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewAntibodyPeriod")&"' "
					
					If Len(Request.Form("txtNewAntibodyComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAntibodyComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
				If Len(Request.Form("txtNewDiureticStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Diuretic' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewDiureticStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticImmuno"))&"' "

					If Len(Request.Form("txtNewDiureticDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDose"))&"' "
					End If

					If Request.Form("chkNewDiureticInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewDiureticDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDays"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticFrequency"))&"' "
					End If

					If Request.Form("chkNewDiureticMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewDiureticAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewDiureticPeriod")&"' "
					
					If Len(Request.Form("txtNewDiureticComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDiureticComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
				If Len(Request.Form("txtNewCytoStartDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Immunosup (PatientID, Category"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Cytokine Inhibitor' "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					If Len(Request.Form("txtNewCytoStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Immuno"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoImmuno"))&"' "

					If Len(Request.Form("txtNewCytoDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoDose"))&"' "
					End If

					If Request.Form("chkNewCytoInd")=1 Then
						strInsert = strInsert & ", Induction"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewCytoDays"))>0 Then
					strInsert = strInsert & ", NumDays"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoDays"))&"' "
					End If

					If Len(Request.Form("txtNewCytoFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewCytoFrequency"))&"' "
					End If

					If Request.Form("chkNewCytoMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					If Request.Form("chkNewCytoAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					'strInsert = strInsert & ", Period"
					'strValues = strValues &", '" & Request.Form("txtNewCytoPeriod")&"' "
					
					If Len(Request.Form("txtNewCytoComment"))>0 then 
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewCytoComment")))&"' "
					strInsert = strInsert & ", CommentedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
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
End If			

                Set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * From RoundVisits Where  RoundID="&Request.QueryString("RID")&" " , oConn, 1, 3
				
				%>
				

				<b><font size="+0.5">Department of Surgery Immunosuppression Management Note</font></b>
				
						<form action="ImmunoManagmt.asp?ID=<%=Request.QueryString("ID")%>&RID=<%=objRS("RoundID")%>&IPID=<%=objRS("InPatientID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">

							Service Date: <input type=text name=txtRoundDate onBlur="validate_date(this,'Round Date')" value="<%=objRS("RoundDate")%>"  size=10>
							<br /><br />
							<%if len(objRS("ImmunoIntro"))>0 then %>
							<textarea rows=6 cols=75 name=txtImmunoIntro  ><%=objRS("ImmunoIntro") %></textarea>
						    <%else %>
						    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					            objRS1.Open "Select LiverType, TxDate From Transplants Where PatientID="&Request.QueryString("ID")&"  and LiverType is not null order by TxDate desc" , oConn, 1, 3 %>
						    <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					            objRS3.Open "Select KidneyType, PancreasType, TxDate From Transplants Where PatientID="&Request.QueryString("ID")&"  and LiverType is null order by TxDate desc" , oConn, 1, 3 %>
						    
						    <textarea rows=6 cols=75 name=txtImmunoIntro  >
S/P Transplant: 
<%if not objRS1.EOF  then response.write objRS1("LiverType")&" Liver on "&objRS1("TxDate")&". "%>
<%if not objRS3.EOF  then %>
<%if Len(objRS3("KidneyType"))>0  then response.write objRS3("KidneyType")&" Kidney on "&objRS3("TxDate")&". "%>
<%if Len(objRS3("PancreasType"))>0  then response.write objRS3("PancreasType")&" Pancreas on "&objRS3("TxDate")&". "%>
<%End If%>
I saw the patient today.
Immunosuppression was checked today.
I have reviewed the patient's current medication and lab values as follows:
							</textarea>
							
							<%objRS1.Close
		                    Set objRS1 = Nothing %>
		                    <%objRS3.Close
		                    Set objRS3 = Nothing %>
		                    <%end if %>
                          
                          
                      <%    sql = "SELECT DISTINCT LabDate=b.collect_dttm,LabPanel=mb.mcode_label,LabTest=mr.mcode_label,Units=test_units,ref_range,LabValue=r.result,LabValueTxt=trim(isnull(t.lab_result_txt,''))" & _
							" FROM pat_id i1,pat_id i2,lab_batt b,mcode mb,lab_result r LEFT JOIN lab_result_txt t" & _
							" ON r.pat_no = t.pat_no" & _
							" AND r.lab_result_seq = t.lab_result_seq" & _
							" AND t.lab_result_txt_order = 0" & _
							" AND t.note_no = 0," & _
							" mcode mr" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = b.pat_no" & _
							" AND b.collect_dttm between dateadd(h,-12,'"&objRS("RoundDate")&"') and dateadd(h,12,'"&objRS("RoundDate")&"')" & _
							" AND b.result_status not in ('P','X')" & _
							" AND b.batt_mcode_seq = mb.mcode_seq" & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.test_mcode_seq = mr.mcode_seq" & _
							" AND mb.mcode_label = 'Tacrolimus by LCMSMS'" & _
							" ORDER BY LabDate desc,LabPanel,LabTest"
							Set rsm = conn_mind.Execute(sql)
                            If Not rsm.EOF Then
                            	response.write "<br><b>Tac Labs (most recent results in 24 hours range)</b><br>" & _
                            	"<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
                            End If
                            Do While Not rsm.EOF
								If labDt <> rsm("LabDate") Then
                                	labDt = rsm("LabDate")
                                	response.write "<tr style='font:9pt Arial'><td colspan=3 align=center><b>"&labDt&"</td></tr>" & _
                                	"<tr style='font:9pt Arial'><td><b>Panel/Test</td><td><b>Result</td><td nowrap><b>Ref. Range</td></tr>"
								End If
								If labPanel <> rsm("LabPanel") Then
                                	labPanel = rsm("LabPanel")
                                	response.write "<tr><td colspan=3><b>"&labPanel&"</td></tr>"
								End If
								If Len(rsm("LabValue")) > 0 Then
									response.write "<tr><td nowrap>&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									response.write "<td nowrap>"&Round(rsm("LabValue"),2)&" "&rsm("Units")&"</td>"
									response.write "<td nowrap>"&rsm("ref_range")&"&nbsp</td></tr>"
								ElseIf Len(rsm("LabValueTxt")) > 0 Then
									response.write "<tr valign=top><td nowrap>&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									response.write "<td>"&rsm("LabValueTxt")&"</td>"
									response.write "<td>&nbsp</td></tr>"
								End If
								rsm.MoveNext
							Loop
							response.write "</table>"   
                             
                            rsm.Close
		                    Set rsm = Nothing 
                            %>
	                	
	                	<br />
					<b>Any significant findings noted as follows:</b>
					<br />Patient is <input type=checkbox name=chkImmunoAdequate value="Yes" <%if objRS("ImmunoAdequate")="Yes" then Response.Write "CHECKED"%>>adequately / <input type=checkbox name=chkImmunoAdequate value="No" <%if objRS("ImmunoAdequate")="No" then Response.Write "CHECKED"%>>inadequately suppressed. 
					
					<br /><input type=checkbox name=chkImmunoChange value="No" <%if objRS("ImmunoChange")="No" then Response.Write "CHECKED"%>>No changes made. / <input type=checkbox name=chkImmunoChange value="Yes" <%if objRS("ImmunoChange")="Yes" then Response.Write "CHECKED"%>>Changes to be made as follows: 
					
					<br /><textarea rows=6 cols=75 name=txtImmunoFindings  ><%=objRS("ImmunoFindings") %></textarea>
						    
                            <br><b>Current Immunosuppression Medication</b>
                            <%Dim lastImmunoDate
			lastImmunoDate="1/1/2012"
			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&" and StopDate Is Null ) order by StartDate asc", oConn, 1, 3
				If not objRS1.EOF then 
				
					If objRS1("StartDate")< #1/1/2012# then
						lastImmunoDate=objRS1("StartDate")
					Else
						lastImmunoDate="1/1/2012"
					End If	
				End If
			
			objRS1.Close
			Set objRS1 = Nothing
				 %>
                        
                        <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="26%" bgcolor="#dbdbdb">Immuno <font color="Red">*</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Frequency</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Induction</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">#Days</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Maint.</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">AR</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<%	
					
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category='Steroid' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
				
					%>
					<tr><td colspan=9><font face="Arial Black">Steroids</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewSteroidStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewSteroidStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewSteroidImmuno>
											<Option value="">
											<Option value="Pred">Pred
											<Option value="Methylpred">Methylpred
											</Select>
											</td>
							<td align="center"><Select name=txtNewSteroidFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewSteroidDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewSteroidInd value=1></td>
							<td align="center"><input type=text name="txtNewSteroidDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewSteroidMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewSteroidAR value=1></td>
							
							<td align="center"><input type=text name="txtNewSteroidComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop						
					objRS1.Close
					Set objRS1 = Nothing
					
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category='TCell Inhibitor' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
					%>
					<tr><td colspan=9><font face="Arial Black">T-Cell Activation Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewTCellStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewTCellStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewTCellImmuno>
											<Option value="">
											<Option value="CSA">CSA
											<Option value="Everolimus">Everolimus
											<Option value="Modified CSA">Modified CSA
											<Option value="Neoral">Neoral
											<Option value="Prograf">Prograf
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											</Select>
											</td>
							<td align="center"><Select name=txtNewTCellFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >Every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewTCellDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewTCellInd value=1></td>
							<td align="center"><input type=text name="txtNewTCellDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewTCellMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewTCellAR value=1></td>
																	
							<td align="center"><input type=text name="txtNewTCellComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop

						
					objRS1.Close
					Set objRS1 = Nothing
					
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category='Antimetabolite' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
					%>

						<tr><td colspan=9><font face="Arial Black">Antimetabolites</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntimetStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntimetStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntimetImmuno>
											<Option value="">
											<Option value="AZA">AZA
											<Option value="Cytoxan">Cytoxan
											<Option value="DSG">DSG
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="MMF Generic">MMF Generic
											<Option value="Myfortic">Myfortic
											</Select>
											</td>
							<td align="center"><Select name=txtNewAntimetFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >Every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewAntimetDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntimetInd value=1></td>
							<td align="center"><input type=text name="txtNewAntimetDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewAntimetMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntimetAR value=1></td>
							<!--td align="center"><Select name=txtNewAntimetPeriod>
											<Option value="">
											<Option value="AM">AM
											<Option value="PM">PM
											</Select>
											</td-->
							<td align="center"><input type=text name="txtNewAntimetComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>

						<%objRS1.MoveNext
						Loop

						
					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category='Antibody' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
					%>
					<tr><td colspan=9><font face="Arial Black">Antibodies</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewAntibodyStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntibodyStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntibodyImmuno>
											<Option value="">
											<Option value="ATG">ATG
											<Option value="IVIG">IVIG
											<Option value="Rituximab">Rituximab
											<Option value="Simulect">Simulect
											</Select>
											</td>
						
							<td align="center"><Select name=txtNewAntibodyFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >Every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
						
							<td align="center"><input type=text name="txtNewAntibodyDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyInd value=1></td>
							<td align="center"><input type=text name="txtNewAntibodyDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewAntibodyMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyAR value=1></td>
							<!--td align="center"><Select name=txtNewAntibodyPeriod>
											<Option value="">
											<Option value="AM">AM
											<Option value="PM">PM
											</Select>
											</td-->
							<td align="center"><input type=text name="txtNewAntibodyComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<!--td align="center"><%=objRS1("Period")%>&nbsp;</td-->
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>
						<%objRS1.MoveNext
						Loop
						
						
					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category='Cytokine Inhibitor' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
					%>
						<tr><td colspan=9><font face="Arial Black">Cytokine Inhibitors</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewCytoStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewCytoStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewCytoImmuno>
											<Option value="">
											<Option value="IL-1 Recept Antagonist">IL-1 Recept Antagonist
											<Option value="Anti-IL-6">Anti-IL-6
											<Option value="Anti-TNF">Anti-TNF
											<Option value="Soluble IL-1 Recept">Soluble IL-1 Recept
											</Select>
											</td>
							<td align="center"><Select name=txtNewCytoFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >Every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewCytoDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewCytoInd value=1></td>
							<td align="center"><input type=text name="txtNewCytoDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewCytoMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewCytoAR value=1></td>
							
							<td align="center"><input type=text name="txtNewCytoComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<!--td align="center"><%=objRS1("Period")%>&nbsp;</td-->
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>
						<%objRS1.MoveNext
						Loop

						
					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&")  and Category='Diuretic' and StartDate>='"&lastImmunoDate&"' order by StartDate Desc", oConn, 1, 3
				
					%>
					<tr><td colspan=9><font face="Arial Black">Diuretics</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewDiureticStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewDiureticStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><input type=text name="txtNewDiureticImmuno" size=15 maxlength=50></td>
							<td align="center"><Select name=txtNewDiureticFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >Every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewDiureticDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewDiureticInd value=1></td>
							<td align="center"><input type=text name="txtNewDiureticDays" size=3 maxlength=4 onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')"></td>

							<td align="center"><input type=checkbox name=chkNewDiureticMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewDiureticAR value=1></td>
							<td align="center"><input type=text name="txtNewDiureticComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><%=objRS1("StartDate")%></td>
							<%If Len(objRS1("StopDate"))>0 then%>
							<td><%=objRS1("StopDate")%></td>
							<%Else%>
							<td><input type=text name=txtStopDateIm<%=objRS1("ImmunoID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<%End If%>
							<td align="center"><%=objRS1("Immuno")%> </td>
							<td align="center"><%=objRS1("Frequency")%>&nbsp;</td>
							<td align="center"><%=objRS1("Dose")%>&nbsp;</td>
							<td align="center"><% If objRS1("Induction") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><%=objRS1("NumDays")%>&nbsp;</td>

							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><%=objRS1("Comment")%></td>
							<%Else%>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
							<%End If%>
						</tr>
						<tr>    <td colspan=9><font size="-2">started by : <%=objRS1("StartedBy")%></font>
							<%If Len(objRS1("StopDate"))>0 then%>
							<font size="-2"> and stopped by : <%=objRS1("StoppedBy")%></font>
							<%End If%>
							</td>
							<%If Len(objRS1("Comment"))>0 then%>
							<td align="center"><font size="-2">by : <%=objRS1("CommentedBy")%></font></td>
							<%Else%>
							<td></td>
							<%End If%>
						</tr>
						<%objRS1.MoveNext
						Loop
						
					objRS1.Close
					Set objRS1 = Nothing%>
					
					</Table>
					
					<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=med&MRN=U<%=objRS2("HospitalNum")%>&page=vbs/patient/medication.asp&ID=<%=objRS2("PatientID")%>>Go to all previously immunosup meds</a>
					
					
				    <br /><br /><b>Communication to RN:</b>
					<%if len(objRS("ImmunoCommunicationDate"))>0 then %>
					    <input type=hidden name="txtImmunoCommunication" value="<%=objRS("ImmunoCommunication")%>" >
							<br /><%=objRS("ImmunoCommunication") %>
						    <%else %>
					 <textarea rows=6 cols=75 name=txtImmunoCommunication  ><%=objRS("ImmunoCommunication") %></textarea>
					 <input type=submit name=btnSubmit value="Send Email Communication" >
                            <%end If %>
                             
				
					<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
						<td>
						<%If FullAccess then%>
						
					    <input type=hidden name="txtRoundID" value="<%=objRS("RoundID")%>" >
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
		objRSRound.Close
		Set objRSRound = Nothing
		
        UserRS.Close
		Set UserRS=Nothing
		
		UserRS1.Close
		Set UserRS1=Nothing

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		conn_mind.Close
	    Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing
		
		
		Sub getLabs()
							sql = "SELECT DISTINCT LabDate=b.collect_dttm,LabPanel=mb.mcode_label,LabTest=mr.mcode_label,Units=test_units,ref_range,LabValue=r.result,LabValueTxt=trim(isnull(t.lab_result_txt,''))" & _
							" FROM pat_id i1,pat_id i2,lab_batt b,mcode mb,lab_result r LEFT JOIN lab_result_txt t" & _
							" ON r.pat_no = t.pat_no" & _
							" AND r.lab_result_seq = t.lab_result_seq" & _
							" AND t.lab_result_txt_order = 0" & _
							" AND t.note_no = 0," & _
							" mcode mr" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = b.pat_no" & _
							" AND b.collect_dttm between dateadd(d,-12,'"&objRS("RoundDate")&"') and dateadd(d,12,'"&objRS("RoundDate")&"')" & _
							" AND b.result_status not in ('P','X')" & _
							" AND b.batt_mcode_seq = mb.mcode_seq" & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.test_mcode_seq = mr.mcode_seq" & _
							" ORDER BY LabDate desc,LabPanel,LabTest"
							Set rsm = conn_mind.Execute(sql)
                            If Not rsm.EOF Then
                            	note = note & "<br><b>Laboratory Studies (most recent results in 24 hours range)</b><br>" & _
                            	"<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>"
                            End If
                            Do While Not rsm.EOF
								If labDt <> rsm("LabDate") Then
                                	labDt = rsm("LabDate")
                                	note = note &"<tr style='font:9pt Arial'><td colspan=3 align=center><b>"&labDt&"</td></tr>" & _
                                	"<tr style='font:9pt Arial'><td><b>Panel/Test</td><td><b>Result</td><td nowrap><b>Ref. Range</td></tr>"
								End If
								If labPanel <> rsm("LabPanel") Then
                                	labPanel = rsm("LabPanel")
                                	note = note &"<tr><td colspan=3><b>"&labPanel&"</td></tr>"
								End If
								If Len(rsm("LabValue")) > 0 Then
									note = note &"<tr><td nowrap>&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td nowrap>"&Round(rsm("LabValue"),2)&" "&rsm("Units")&"</td>"
									note = note &"<td nowrap>"&rsm("ref_range")&"&nbsp</td></tr>"
								ElseIf Len(rsm("LabValueTxt")) > 0 Then
									note = note &"<tr valign=top><td nowrap>&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td>"&rsm("LabValueTxt")&"</td>"
									note = note &"<td>&nbsp</td></tr>"
								End If
								rsm.MoveNext
							Loop
							note = note & "</table>"

					    	
					End Sub%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


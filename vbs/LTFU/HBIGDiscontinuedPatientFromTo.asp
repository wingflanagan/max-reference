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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					
					Dim SQL
					Dim MRN
					Dim conn_amalga
					Dim MindRS
					Dim amalgaRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim strSQL3
					Dim TiterLevel
					Dim TiterDate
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
					

					Set conn_amalga = Server.CreateObject("ADODB.Connection")
					conn_amalga.Open Session("conn_amalga")
					conn_amalga.CommandTimeout = 600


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
			
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
				
					<tr> <td colspan="2"><p>Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
					</tr>
					<tr> <td><p>Labs from: <font color="Blue"><%=objRS2("Laboratory")%></font></p></td>
					</tr>
			</table>
			
		<hr color="#191995">
				
	
									
		<%If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from LTFUHBV where (PatientID =" & Request.QueryString("ID")&") and   StaffReview IS Null ", oConn, 1, 3

					Do While not objRS1.EOF
					If Len(Request.Form("txtLabsDueDate"&objRS1("HBVID")))>0 then
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE LTFUHBV SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LabsDueDate = '"& Cstr(Request.Form("txtLabsDueDate"&objRS1("HBVID")))&"'"
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("HBVID"))))&"'"
						If Request.Form("txtReviewed"&objRS1("HBVID"))=1 Then
						strSQL = strSQL & ", StaffReview = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", ReviewDate = '"&Date&"'"
						End If
												
						'Set the Where clause
						strSQL = strSQL & " Where (HBVID =" & objRS1("HBVID")&") "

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
					objRS1.MoveNext
					Loop


					

					objRS1.Close
					Set objRS1 = Nothing


				End If


			
	

		
		%>
			<%Set objRS3 = Server.CreateObject("ADODB.Recordset")
			objRS3.Open "Select * From LTFUHBV where PatientID="&Request.QueryString("ID")&" and (LabsDueDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' )  order by LabsDueDate Desc" , oConn, 1, 3
				%>
				
				<form action="HBIGDiscontinuedPatientFromTo.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate" ID="Form3">
				From <input type="text" name="txtStartDate" size=7 onBlur="validate_date(this,'Start Date')" ID="Text5">
				To <input type="text" name="txtEndDate" size=7 onBlur="validate_date(this,'End Date')"  ID="Text6">
					<input type="hidden" name="Action" value="FromTo" ID="Hidden5">
					<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>' ID="Hidden6">
					<input type=submit name=btnSubmit value="Preview" ID="Submit3">
					</form>
			<form action="HBIGDIscontinuedPatientFromTo.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate" ID="Form1">
				<input type="hidden" name="Action" value="Update" >	
				<input type="hidden" name="txtStartDate" value="<%=Request.Form("txtStartDate")%>" >
				<input type="hidden" name="txtEndDate" value="<%=Request.Form("txtEndDate")%>" >
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-2">Labs Target Date</font><font color="Red">*</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Reviewed</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Labs Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">HBV PCR</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">HBVsAG</font></th>
				<th bgcolor="#dbdbdb"><font size="-2">Comments</font></th>
			
			<%If not objRS3.EOF  then
				Do While not objRS3.EOF
					
					HBVsagResult=""
					
					PCRResult=""
					LabsDate =""
				
				set objRS = Server.CreateObject("ADODB.Recordset")
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
							
				objRS.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate='"&objRS3("LabsDueDate")&"' and LabNum in (110, 60, 113)  order by LabDate DESC" , oConn, 1, 3
				
				MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		 sql = "SELECT code=lx.ObservationId,lab_result_txt=lx.ObservationValue,collect_dttm=lr.ObservationDtTm   " & _
		"FROM azAEID.dbo.AEID203 e3," & _
        "azAEID.dbo.AEID201 e1," & _
        "azLab.dbo.OBR601 lr," & _
        "azLab.dbo.OBX601 lx," & _
        "uwCSI.dbo.max_labs m " & _
        "WHERE e3.SOIDexternal = '" & MRN & "' " & _
        "AND e3.OID = e1.OID " & _
        "AND e1.EID = lr.EID " & _
		"AND lr.ObservationDtTm ='"&objRS3("LabsDueDate")&"'   " & _
        "AND lr.EID = lx.EID " & _
        "AND lr.FillerOrderNo = lx.FillerOrderNo " & _
        "AND lr.UniversalServiceId = lx.UniversalServiceId " & _
		"AND lx.ObservationId in ('HBVQNR','HBVPQR','HBAG','HBVQR') " 
		Set amalgaRS = conn_amalga.Execute(sql)
				
					adVarChar = 200
					adInteger = 3
					adDate = 7
	

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50
					
					'Open the recordset
					objRS1.Open

					'Loop through the recordset amalgaRS adding each record to the objRS1
					Do While Not amalgaRS.EOF
					If Len(amalgaRS("lab_result_txt"))>0 Then
					
						
						IF amalgaRS("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = amalgaRS("lab_result_txt")
							objRS1("LabNum") = 110
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = amalgaRS("lab_result_txt")
							objRS1("LabNum") = 113
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						IF amalgaRS("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = amalgaRS("lab_result_txt")
							objRS1("LabNum") = 113
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If

						IF amalgaRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = amalgaRS("lab_result_txt")
							objRS1("LabNum") = 60
							objRS1("LabDate") = amalgaRS("collect_dttm")
        						objRS1.Update
						End If
						
					End If
					amalgaRS.MoveNext
					Loop

								


					'Loop through the recordset objRS adding each record to the objRS1
					Do While Not objRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	 objRS1("LabValue") = objRS("LabValue")
						objRS1("LabNum") = objRS("LabNum")
						objRS1("LabDate") = objRS("LabDate")
						objRS1.Update

					objRS.MoveNext
					Loop


					objRS1.Sort = "LabDate desc"
					
				
				
				If not objRS1.EOF  then

					'Find  latest date
					objRS1.MoveFirst
					Do until objRS1("LabNum")=110 or objRS1("LabNum")=113 or objRS1("LabNum")=60 
						objRS1.MoveNext
						If objRS1.EOF then Exit Do
					Loop
					If not objRS1.EOF then
						LabsDate = objRS1("LabDate")
					End If
	

					'Find  latest HBVsag  data
					objRS1.MoveFirst
					Do until objRS1("LabNum")=60 and objRS1("LabDate")=LabsDate
						objRS1.MoveNext
						If objRS1.EOF then Exit Do
					Loop
					If not objRS1.EOF then
						HBVsagResult = objRS1("LabValue")
					
					End If
					
					
					'Find  latest HBVPCR  data
					objRS1.MoveFirst
					Do until (objRS1("LabNum")=110 or objRS1("LabNum")=113)  and objRS1("LabDate")=LabsDate
						objRS1.MoveNext
						If objRS1.EOF then Exit Do
					Loop
					If not objRS1.EOF then
						PCRResult = objRS1("LabValue")
						
					End If
				
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
				
					amalgaRS.Close
					Set amalgaRS = Nothing
				End If
				

				if Len(objRS3("StaffReview"))>0 then%>
				<tr>	
					<td align="center"><%=objRS3("LabsDueDate")%></TD>
					<td align="center"><font size="-2"><%="<font size=-2>by: "&objRS3("StaffReview")&" "&objRS3("ReviewDate")&"</font>"%>&nbsp;</td>
					<td align="center"><font size="-2"><%=LabsDate%>&nbsp;</td>
					<td align="center"><font size="-2"><%=PCRResult%>&nbsp;</td>
					<td align="center"><font size="-2"><%=HBVsagResult%>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS3("Comments")%>&nbsp;</TD>
					
				</tr>
				<%else%>
				<tr>	
					<td align="center"><input type=text name="txtLabsDueDate<%=objRS3("HBVID")%>" value="<%=objRS3("LabsDueDate")%>" onBlur="validate_date(this,'Target Date')" maxlength=10 size=10 ID="Text3"></TD>
					<td align="center"><font size="-2"><input type=checkbox name="txtReviewed<%=objRS3("HBVID")%>" value=1 ID="Checkbox1"> </td>
					<td align="center"><font size="-2"><%=LabsDate%>&nbsp;</td>
					<td align="center"><font size="-2"><%=PCRResult%>&nbsp;</td>
					<td align="center"><font size="-2"><%=HBVsagResult%>&nbsp;</td>
					<td align="center"><font size="-2"><input type=text name="txtComments<%=objRS3("HBVID")%>" value="<%=objRS3("Comments")%>" size=30 ID="Text4"></TD>
					
				</tr>
				<%End If%>

			<%		

				objRS3.MoveNext
				Loop%>
					

			<%End IF%>
	
			</table>	

			<%	objRS3.Close
				Set objRS3 = Nothing%>
		
				<table>
				<tr>
				<td><%if FullAccess then%>
						<center><input type=submit name=btnSubmit value="Save"><Input Type="reset" Value="Reset"></center>
					<%end If%>
					</form></td>
				
				</tr>
				</table>
				<br>

			<%
					UserRS.Close
					Set UserRS=Nothing
					
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing

					conn_amalga.Close
					Set conn_amalga = Nothing
						%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>



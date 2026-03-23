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

<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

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
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim oRS1
					Dim strSQL5
					Dim objCmd5
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim blnCriticalError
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
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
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
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

' *******************************************************************************************************
' * Step1: Display the Outcome data of a selected recipient from scroll bar
' *******************************************************************************************************
			If objRS2("PatientType")="Donor"  Then

			If Request.Form("Action") = "Update" Then
			
			adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE Workup SET "

					'Add the value to the SQL string
					strSQL = strSQL & " WLastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", DonorAgree = '"
					If Request.Form("txtDonorAgreeDirected")=1 Then
					strSQL = strSQL & "Directed "
					End If
					If Request.Form("txtDonorAgreeSCH")=1 Then
					strSQL = strSQL & "SCH "
					End If
					If Request.Form("txtDonorAgreeNKR")=1 Then
					strSQL = strSQL & "NKR "
					End If
					If Request.Form("txtDonorAgreeDE")=1 Then
					strSQL = strSQL & "DE "
					End If
					If Request.Form("txtDonorAgreeNonDirected")=1 Then
					strSQL = strSQL & "Non-directed "
					End If
					If Request.Form("txtDonorAgreeLocalLab")=1 Then
					strSQL = strSQL & "Local lab "
					End If
					If Request.Form("txtDonorAgreeOutsideLab")=1 Then
					strSQL = strSQL & "Outside lab "
					End If
					If Request.Form("txtDonorAgreeOutsideEval")=1 Then
					strSQL = strSQL & "Outside eval "
					End If
					If Request.Form("txtDonorAgreeIntSwap")=1 Then
					strSQL = strSQL & "Internal swap "
					End If
					strSQL = strSQL & "'"


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
					
					
					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select ReferralID from WorkupDonor Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					If oRS1.EOF Then
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into WorkupDonor ( ReferralID) Values ( " &CStr(Request.QueryString("Referral")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

					End If

					oRS1.Close
					Set oRS1 = Nothing
					
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE WorkupDonor SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", IncompatibleComment = '"& Cstr(newstr(Request.Form("txtIncompatibleComment"))) & "'"
				
					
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
					

			'Wait list activities
					'Set required variables
					

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.NKRList where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF

						
						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.NKRList SET "

						'Add the value to the SQL string
						strSQL = strSQL & " StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("ListID")))&"'"
						If Len(Request.Form("txtStopDate"&objRS1("ListID")))=0 Then
							strSQL = strSQL & ", StopDate = Null"
						Else
							strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("ListID")))&"'"
						End If
    					strSQL = strSQL & ", Alias = '"& Cstr(Request.Form("txtAlias"&objRS1("ListID")))&"'"
						strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("ListID"))))&"'"
						
						'Set the Where clause
						strSQL = strSQL & " Where (ListID =" & objRS1("ListID")&") "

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


					If Len(Request.Form("txtNewStartDate"))>0 Then
					

						'Start building the SQL string
						strInsert = "Insert into max_adm.NKRList (PatientID, StartDate"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & ", '" & Cstr(Request.Form("txtNewStartDate"))&"' "

												
						If Len(Request.Form("txtNewStopDate"))>0 Then
						strInsert = strInsert & ", StopDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewStopDate"))&"' "
						End If
						
						strInsert = strInsert & ", Alias"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewAlias")))&"' "

						strInsert = strInsert & ", Comment"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewComment")))&"' "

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
					
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.NKRRecipient where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

                    If objRS1.EOF then
                            'Start building the SQL string
						    strInsert = "Insert into max_adm.NKRRecipient (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) 
									
						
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
                        
					
					'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.NKRRecipient SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
						If Len(Request.Form("txtDOB"))=0 Then
							strSQL = strSQL & ", DOB = Null"
						Else
							strSQL = strSQL & ", DOB = '"& Cstr(Request.Form("txtDOB"))&"'"
						End If
    					strSQL = strSQL & ", LastName = '"& Cstr(newstr(Request.Form("txtLastName")))&"'"
						strSQL = strSQL & ", FirstName = '"& Cstr(newstr(Request.Form("txtFirstName")))&"'"
						strSQL = strSQL & ", MiddleName = '"& Cstr(newstr(Request.Form("txtMiddleName")))&"'"
						strSQL = strSQL & ", Address = '"& Cstr(newstr(Request.Form("txtAddress")))&"'"
						strSQL = strSQL & ", Phones = '"& Cstr(newstr(Request.Form("txtPhones")))&"'"
						strSQL = strSQL & ", TxCenter = '"& Cstr(newstr(Request.Form("txtTxCenter")))&"'"
						strSQL = strSQL & ", Insurance = '"& Cstr(newstr(Request.Form("txtInsurance")))&"'"
						strSQL = strSQL & ", SwapChain = '"& Cstr(newstr(Request.Form("txtSwapChain")))&"'"
						strSQL = strSQL & ", ABO = '"& Cstr(Request.Form("txtABO"))&"'"
						strSQL = strSQL & ", NKRAliasNum = '"& Cstr(Request.Form("txtNKRAliasNum"))&"'"
						If Len(Request.Form("txtNKRChain"))=0 Then
							strSQL = strSQL & ", NKRChain = Null"
						Else
							strSQL = strSQL & ", NKRChain = '"& Cint(Request.Form("txtNKRChain"))&"'"
						End If
						If Len(Request.Form("txtNKRCluster"))=0 Then
							strSQL = strSQL & ", NKRCluster = Null"
						Else
							strSQL = strSQL & ", NKRCluster = '"& Cint(Request.Form("txtNKRCluster"))&"'"
						End If
						If Len(Request.Form("txtNKRPosition"))=0 Then
							strSQL = strSQL & ", NKRPosition = Null"
						Else
							strSQL = strSQL & ", NKRPosition = '"& Cint(Request.Form("txtNKRPosition"))&"'"
						End If
						
						'Set the Where clause
						strSQL = strSQL & " Where (PatientID =" &Request.QueryString("ID")&") "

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

	

				
' *******************************************************************************************************
' * Step2: Display the NKRActiv list of a selected patient from scrollbar
' *******************************************************************************************************
                Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select Workup.DonorAgree, WorkupDonor.IncompatibleComment from Workup LEFT OUTER JOIN  WorkupDonor ON WorkupDonor.ReferralID = Workup.ReferralID where (Workup.ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3
%>
					
				<form action="NKRActiv.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">	
                <font face="Arial Black">Donor Exchange </font>
					
					<br />Donor Type: <input type=checkbox name="txtDonorAgreeDirected" value=1 <% If InStr(objRS("DonorAgree"),"Directed") Then Response.Write "CHECKED"%>>Directed
							<input type=checkbox name="txtDonorAgreeSCH" value=1 <% If InStr(objRS("DonorAgree"),"SCH") Then Response.Write "CHECKED"%>>SCH
							<input type=checkbox name="txtDonorAgreeDE" value=1 <% If InStr(objRS("DonorAgree"),"DE") Then Response.Write "CHECKED"%>>DE<input type=checkbox name="txtDonorAgreeNKR" value=1 <% If InStr(objRS("DonorAgree"),"NKR") Then Response.Write "CHECKED"%>>NKR
							<input type=checkbox name="txtDonorAgreeNondirected" value=1 <% If InStr(objRS("DonorAgree"),"Non-directed") Then Response.Write "CHECKED"%>>Non-directed
							<input type=checkbox name="txtDonorAgreeLocalLab" value=1 <% If InStr(objRS("DonorAgree"),"Local lab") Then Response.Write "CHECKED"%>>Local lab
							<input type=checkbox name="txtDonorAgreeOutsideLab" value=1 <% If InStr(objRS("DonorAgree"),"Outside lab") Then Response.Write "CHECKED"%>>Outside lab
							<br /><input type=checkbox name="txtDonorAgreeOutsideEval" value=1 <% If InStr(objRS("DonorAgree"),"Outside eval") Then Response.Write "CHECKED"%>>Outside eval
							<input type=checkbox name="txtDonorAgreeIntSwap" value=1 <% If InStr(objRS("DonorAgree"),"Internal swap") Then Response.Write "CHECKED"%>>Internal swap
					<br />
					Incompatibility Reason:
					<br /><textarea  rows=3 cols=70 name=txtIncompatibleComment ID="Textarea2" ><%=objRS("IncompatibleComment")%></textarea>		
					<br />
					<br />
					<%objRS.Close
					Set objRS = Nothing


				Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select* from max_adm.NKRList where (PatientID =" & Request.QueryString("ID")&") order by StartDate desc", oConn, 1, 3

					%>
					
					
					<font face="Arial Black">National Kidney Registry </font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							<td bgcolor="#dbdbdb" width="19%" align="center">Listed Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Delisted Date</td>
								<td bgcolor="#dbdbdb" width="14%" align="center">Donor Alias#</td>
								<td bgcolor="#dbdbdb" width="10%" align="center">Comment</td>
							</tr>
							<tr>
								<td align="center"><input type=text name=txtNewStartDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewStopDate onBlur="validate_date(this,'Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewAlias maxlength=50 size=10></td>
								<td align="center"><input type=text name=txtNewComment maxlength=500 size=50></td>
							</tr>
							<%Do While not objRS.EOF%>
							<tr>
								<td align="center"><input type=text name="txtStartDate<%=objRS("ListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("StartDate")%>"></td>
								<td align="center"><input type=text name="txtStopDate<%=objRS("ListID")%>" size=10 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS("StopDate")%>" ></td>
								<td align="center"><input type=text name="txtAlias<%=objRS("ListID")%>" size=10 maxlength=50 value="<%=objRS("Alias")%>"></td>
                                <td align="center"><input type=text name="txtComment<%=objRS("ListID")%>" size=50 maxlength=500 value="<%=objRS("Comment")%>"></td>
    						</tr>
							<%objRS.MoveNext
							Loop%>
						</table>
						
						<%objRS.Close
						Set objRS = Nothing
						
						Set objRS =  Server.CreateObject("ADODB.Recordset")
				        objRS.Open "Select* from max_adm.qNKRRecipient where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3

                       

						%>
                    <br /><br />
					<font face="Arial Black">NKR Information</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
					<tr>
							<td bgcolor="#dbdbdb" >Last Name </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >First Name</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td ><input  type="text" name=txtLastname size=22 maxlength=50	value="<%=objRS("Lastname")%>" ></td>
							<td ></td>
							<td ><input  type="text" name=txtFirstname size=22 maxlength=50 value="<%=objRS("Firstname")%>" ID="Text32"></td>
							<td></td>
							<td><input type=text name=txtMiddlename size=22 maxlength=50 value="<%=objRS("Middlename")%>" ID="Text3"></td>
						
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Birthdate </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Recipient Alias#</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >ABO</td>
						</tr>
						<tr>
							<td ><input type="text" name=txtDOB size=15 maxlength=50	value="<%=objRS("DOB")%>" ></td>
							<td ></td>
							<td ><input  type="text" name=txtNKRAliasNum size=15 maxlength=50 value="<%=objRS("NKRAliasNum")%>" ID="Text1"></td>
							<td></td>
							<td><input type=text name=txtABO size=15 maxlength=50 value="<%=objRS("ABO")%>" ID="Text2"></td>
						
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Phone</td>
							
						</tr>
						<tr>
							
							<td colspan="3"><input  type="text" name=txtAddress size=60 maxlength=500 value="<%=objRS("Address")%>" ID="Text4"></td>
							<td></td>
							<td><input type=text name=txtPhones size=22 maxlength=50 value="<%=objRS("Phones")%>" ID="Text5"></td>
						
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="5">Insurance/Contact Information</td>
														
						</tr>
						<tr>
							<td colspan="5"><textarea  rows=5 cols=70 name=txtInsurance ID="Textarea4" ><%=objRS("Insurance")%></textarea></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="5">Transplant Center Information</td>
														
						</tr>
						<tr>
							<td colspan="5"><textarea  rows=5 cols=70 name=txtTxCenter ID="Textarea1" ><%=objRS("TxCenter")%></textarea></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Chain#</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Cluster#</td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Position#</td>
						</tr>
						<tr>
							<td ><input  type="text" name=txtNKRChain size=5 maxlength=5	value="<%=objRS("NKRChain")%>" ></td>
							<td ></td>
							<td ><input  type="text" name=txtNKRCluster size=5 maxlength=5 value="<%=objRS("NKRCluster")%>" ID="Text7"></td>
							<td></td>
							<td><input type=text name=txtNKRPosition size=5 maxlength=5 value="<%=objRS("NKRPosition")%>" ></td>
						
						</tr>
						
					</table>
					<hr>
					
					
						
					<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr><td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%end If%>
							</form></td>
							
						</tr>
					</table>
					
				<%	
				
		End If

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


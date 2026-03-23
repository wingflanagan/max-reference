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
					Dim objParm1
					Dim objParm2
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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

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
				<%

			If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtInitialDate"))>0 Then
					
						'Start building the SQL string
					    strInsert = "Insert into max_adm.HCVTreatmt (PatientID, InitialDate,  ProviderID, TreatmtStatus, Comments"
					    strValues = "Values ('" &CStr(Request.QueryString("ID")) & "', '" &CStr(Request.Form("txtInitialDate")) & "','" &CStr(Request.Form("txtProviderID")) & "' , '" &CStr(Request.Form("txtTreatmtStatus")) & "' , '" &Cstr(newstr(Request.Form("txtComments"))) & "'   "
                        
                        strInsert = strInsert & ", TerminatedDate"
                        If len(Request.Form("txtTerminatedDate"))>0 then
						strValues = strValues &", '" & Cstr(Request.Form("txtTerminatedDate"))&"' "
						Else
						strValues = strValues &", NULL "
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

			End If%>
			
			


					<%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHCVTreatmtList Where (PatientID =" & Request.QueryString("ID")&") order by InitialDate desc", oConn, 1, 3
					
					If not objRS.EOF then%>
					
					<font face="Arial Black">History of HCV Treatment</font>
					<form action="history.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
                            <input type="hidden" name="Action" value="Update">
									
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Treatment Referral Date<font color="Red">*</font></td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>End of Referral Date</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Provider</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</td>
							    <td></td>
							</tr>
							
							<tr>
							     <td align="center"><input type=text name="txtInitialDate" onBlur="validate_date(this,'Initial Date')" maxlength=10 size=10 ></td>
							     <td align="center"><input type=text name="txtTerminatedDate" onBlur="validate_date(this,'Terminated Date')"  maxlength=10 size=10 ></td>
							     <td><Select name=txtProviderID >
									                <Option >
									                <Option value = "768" >Lyou
									                <Option value = "118" >Rossiter
								                </Select> </td>
							     <td> <Select name="txtTreatmtStatus" ID="Select1">
									    <Option >
									    <Option >Prior auth
									    <Option >Co-pay assist/Patient assist
									    <Option >On treatment
									    <Option >On hold
							            	</Select></td>
							     <td><textarea rows=3 cols=25 name=txtComments></textarea> </td>
							     <%if Session("user_id")="mpeccoud" or Session("user_id")="wulffp" or Session("user_id")="kattie" or Session("user_id")="doctorc" or Session("user_id")="iliou" or Session("user_id")="renuka" or Session("user_id")="leiyu" or Session("user_id")="rexc" or Session("user_id")="rossiter"  or   Session("user_id")="mlyou720" or Session("user_id")="mhawley"  or Session("user_id")="khussain" or Session("user_id")="stenwall" or Session("user_id")="hoti" or Session("user_id")="kelsey8" or Session("user_id")="amyl2813" or Session("user_id")="rnorth" or Session("user_id")="mkester" or Session("user_id")="sthager2" then %>
							     <td><input type=submit name=btnSubmit value="Save" ></form></td>
							     <%else %>
							     <td></form></td>
							     <%End If %>
							</tr>
							 <%Do While not objRS.EOF%>		
							 <form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							 <tr>
							     <td align="center"><%=objRS("InitialDate")%></td>
							     <td align="center"><%=objRS("TerminatedDate") %> &nbsp;</td>
							     <td align="center"><%=objRS("ProviderName")%> &nbsp;</td>
							     <td align="center"> <%=objRS("TreatmtStatus")%> &nbsp;</td>
							     <td><%=objRS("Comments")%> &nbsp; </td>
							     <td align="center"><input type=submit name=btnSubmit value="Open" >
							        <input type="hidden" name="txtHCVID" value=<%=objRS("HCVID")%> ></td>
							</tr>
							 </form>
							 <%objRS.MoveNext
							            Loop
							            %>
						</Table>
					<hr color="#191995">
                        <font face="Arial Black">Reports</font>
                        <table border=0 cellpadding="0" cellspacing="0" width="100%">
			  
			
				        <tr><form target="report" action="CurrentPatients.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						    <td><b>Currently Treated HCV Patients</td>
							<td>For Provider :
							<select name=txtProvider>
							<option>
							<option value="Rossiter">Rossiter
							<option value="Lyou">Lyou
							</select></td>
							
							<td><input type=submit name=btnSubmit value="View"></td>
							
							</form>
						</tr>
						<tr><form target="report" action="PastTreated.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						    <td><b>HCV Patients Ended Treatment</td>
							<td>For Provider :
							<select name=txtProvider>
							<option>
							<option value="Rossiter">Rossiter
							<option value="Lyou">Lyou
							</select></td>
							<td><input type=submit name=btnSubmit value="View"></td>
							</form>
						</tr>
						</table>
					
				<%Else
				
				Response.write "NO HCV TREATMENT REPORTED. TO START A TREATMENT REFERRAL GO TO TREATMENT PLAN."
				
				End If	
				
				'Close and dereference database objects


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


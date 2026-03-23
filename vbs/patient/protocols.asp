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
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim i
					Dim jDate
					Dim iblank
					Dim ioption
					Dim iAdd
					Dim previousValue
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
					oConn.open Session("conn_max")%>

<SCRIPT LANGUAGE="JavaScript">
<!--
v=false;
//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript1.1">
<!--
if (typeof(Option)+"" != "undefined") v=true;
//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){a=new Array(22);
}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	a[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	a[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}


function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");

newCat();
O("","");


newCat();
O("","");
O("Tacrolimus","Tacrolimus");
O("Cyclosporine","Cyclosporine");
O("Steroids","Steroids");
O("Sirolimus","Sirolimus");
O("MMF","MMF");
O("Myfortic","Myfortic");
O("Azathioprine","Azathioprine");
O("ATG","ATG");
O("Anti-IL2","Anti-IL2");
O("OKT3","OKT3");

newCat();
O("","");


newCat();
O("","");
O("Belatacept","Belatacept");
O("Tacrolimus","Tacrolimus");
O("Cyclosporine","Cyclosporine");
O("Steroids","Steroids");
O("Sirolimus","Sirolimus");
O("MMF","MMF");
O("Myfortic","Myfortic");
O("Azathioprine","Azathioprine");
O("ATG","ATG");
O("Anti-IL2","Anti-IL2");
O("OKT3","OKT3");
O("Ganciclovir","Ganciclovir");
O("Acyclovir","Acyclovir");
O("Cytogam","Cytogam");
O("Gamimune N 10%","Gamimune N 10%");
O("Gammagard SD","Gammagard SD");
O("HBIG","HBIG");
O("Lamividene","Lamividene");

newCat();
O("","");



newCat();
O("","");
O("Ganciclovir","Ganciclovir");
O("Acyclovir","Acyclovir");
O("Cytogam","Cytogam");
O("Gamimune N 10%","Gamimune N 10%");
O("Gammagard SD","Gammagard SD");

newCat();
O("","");


newCat();
O("","");
O("HBIG","HBIG");
O("Lamividene","Lamividene");

newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");
O("Incivek","Incivek");




newCat();
O("","");
O("Tacrolimus","Tacrolimus");
O("Cyclosporine","Cyclosporine");
O("Steroids","Steroids");
O("Sirolimus","Sirolimus");
O("MMF","MMF");
O("Myfortic","Myfortic");
O("Azathioprine","Azathioprine");
O("ATG","ATG");
O("Anti-IL2","Anti-IL2");
O("OKT3","OKT3");
O("Ganciclovir","Ganciclovir");
O("Acyclovir","Acyclovir");
O("Cytogam","Cytogam");
O("Gamimune N 10%","Gamimune N 10%");
O("Gammagard SD","Gammagard SD");
O("HBIG","HBIG");
O("Lamividene","Lamividene");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");
O("Tacrolimus","Tacrolimus");
O("Cyclosporine","Cyclosporine");
O("Steroids","Steroids");
O("Sirolimus","Sirolimus");
O("MMF","MMF");
O("Myfortic","Myfortic");
O("Azathioprine","Azathioprine");
O("ATG","ATG");
O("Anti-IL2","Anti-IL2");
O("OKT3","OKT3");
O("Ganciclovir","Ganciclovir");
O("Acyclovir","Acyclovir");
O("Cytogam","Cytogam");
O("Gamimune N 10%","Gamimune N 10%");
O("Gammagard SD","Gammagard SD");
O("HBIG","HBIG");
O("Lamividene","Lamividene");


newCat();
O("","");

newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");

newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");


newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");


newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");

newCat();
O("","");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");
O("Belatacept","Belatacept");
O("Tacrolimus","Tacrolimus");
O("Cyclosporine","Cyclosporine");
O("Steroids","Steroids");
O("Sirolimus","Sirolimus");
O("MMF","MMF");
O("Myfortic","Myfortic");
O("Azathioprine","Azathioprine");
O("ATG","ATG");
O("Anti-IL2","Anti-IL2");
O("OKT3","OKT3");
O("Ganciclovir","Ganciclovir");
O("Acyclovir","Acyclovir");
O("Cytogam","Cytogam");
O("Gamimune N 10%","Gamimune N 10%");
O("Gammagard SD","Gammagard SD");
O("HBIG","HBIG");
O("Lamividene","Lamividene");
O("Ribavirin","Ribavirin");
O("Interferon","Interferon");
} // if (v)

function relate(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtGONewMed1) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<a[j].length;i++){
			options[i] = new Option(a[j][i].text,a[j][i].value);
		}
		options[0].selected = true;
	}

	with (document.GOfrmDisplay.txtGONewMed2) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<a[j].length;i++){
			options[i] = new Option(a[j][i].text,a[j][i].value);
		}
		options[0].selected = true;
	}

	with (document.GOfrmDisplay.txtGONewMed3) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<a[j].length;i++){
			options[i] = new Option(a[j][i].text,a[j][i].value);
		}
		options[0].selected = true;
	}

	with (document.GOfrmDisplay.txtGONewMed4) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<a[j].length;i++){
			options[i] = new Option(a[j][i].text,a[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>


					<%adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					If Len(Request.QueryString ("IPID"))>0 Then
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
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
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%ElseIf Len(Request.QueryString ("VID"))>0 Then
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
					%>
					
				<td valign="top" width="597">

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
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%Else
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
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%End If

			If Request.Form("Action") = "SaveGO" Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Protocols where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Protocols SET "

				'Add the value to the SQL string
				strSQL = strSQL & "StartDate = '"& Cstr(Request.Form("txtGOStartDate"&objRS1("ProtocolID"))) & "'"
				If Len(Request.Form("txtGOStopDate"&objRS1("ProtocolID")))>0 Then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtGOStopDate"&objRS1("ProtocolID"))) & "'"
				Else
				strSQL = strSQL & ", StopDate = Null"
				End If
				strSQL = strSQL & ", OtherType = '"& Cstr(newstr(Request.Form("txtGOOtherType"&objRS1("ProtocolID"))))&"'"
				strSQL = strSQL & ", Med1 = '"& Cstr(Request.Form("txtGOMed1"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med2 = '"& Cstr(Request.Form("txtGOMed2"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med3 = '"& Cstr(Request.Form("txtGOMed3"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med4 = '"& Cstr(Request.Form("txtGOMed4"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", OtherMed = '"& Cstr(newstr(Request.Form("txtGOOtherMed"&objRS1("ProtocolID"))))&"'"
				strSQL = strSQL & ", Med1Dose = '"& Cstr(Request.Form("txtGOMed1Dose"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med2Dose = '"& Cstr(Request.Form("txtGOMed2Dose"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med3Dose = '"& Cstr(Request.Form("txtGOMed3Dose"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", Med4Dose = '"& Cstr(Request.Form("txtGOMed4Dose"&objRS1("ProtocolID")))&"'"
				strSQL = strSQL & ", OtherDose = '"& Cstr(newstr(Request.Form("txtGOOtherDose"&objRS1("ProtocolID"))))&"'"

				'Set the Where clause
				strSQL = strSQL & " Where (ProtocolID =" & objRS1("ProtocolID")&") "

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

				If Len(Request.Form("txtGONewDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Protocols (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewDate"))&"' "
					strInsert = strInsert & ", Purpose"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewPurpose"))&"' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewType"))&"' "

					If Len(Request.Form("txtGONewStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewStopDate"))&"' "
					End If

					If Len(Request.Form("txtGONewOtherType"))>0 Then
					strInsert = strInsert & ", OtherType"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtGONewOtherType")))&"' "
					End If

					If Len(Request.Form("txtGONewMed1"))>0 Then
					strInsert = strInsert & ", Med1"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed1"))&"' "
					End If

					If Len(Request.Form("txtGONewMed2"))>0 Then
					strInsert = strInsert & ", Med2"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed2"))&"' "
					End If

					If Len(Request.Form("txtGONewMed3"))>0 Then
					strInsert = strInsert & ", Med3"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed3"))&"' "
					End If

					If Len(Request.Form("txtGONewMed4"))>0 Then
					strInsert = strInsert & ", Med4"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed4"))&"' "
					End If

					If Len(Request.Form("txtGONewOtherMed"))>0 Then
					strInsert = strInsert & ", OtherMed"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtGONewOtherMed")))&"' "
					End If

					If Len(Request.Form("txtGONewMed1Dose"))>0 Then
					strInsert = strInsert & ", Med1Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed1Dose"))&"' "
					End If

					If Len(Request.Form("txtGONewMed2Dose"))>0 Then
					strInsert = strInsert & ", Med2Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed2Dose"))&"' "
					End If

					If Len(Request.Form("txtGONewMed3Dose"))>0 Then
					strInsert = strInsert & ", Med3Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed3Dose"))&"' "
					End If

					If Len(Request.Form("txtGONewMed4Dose"))>0 Then
					strInsert = strInsert & ", Med4Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtGONewMed4Dose"))&"' "
					End If

					If Len(Request.Form("txtGONewOtherDose"))>0 Then
					strInsert = strInsert & ", OtherDose"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtGONewOtherDose")))&"' "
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

					<% Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" order by StartDate Desc" , oConn, 1, 3%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td align="center"><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="LiverTaper">
									<input type=submit name=btnSubmit value="Steroid Taper for Liver Transplant"></form></td>
							<td align="center"><form action="steroidTaper.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="PancreasTaper">
									<input type=submit name=btnSubmit value="Steroid Taper for Pancreas Transplant"></form></td>
						</tr>
					</table>
					<font face="Arial Black">Protocols</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr><form name="GOfrmDisplay" action="protocols.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString ("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="Action" value="SaveGO">

							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Purpose</td>
							<td align="center" width="28%" bgcolor="#dbdbdb">Type <font color="Red">*</font></td>
							<td align="center" width="36%" bgcolor="#dbdbdb">Medications</td>
							<td align="center" width="36%" bgcolor="#dbdbdb">Dosages</td>
						</tr>
						<tr>
							<td><input type=text name=txtGONewDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtGONewStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center">
											<SELECT NAME="txtGONewPurpose">
											<OPTION VALUE="">
											<OPTION VALUE="HCV Treatment">HCV Treatment
											<OPTION VALUE="UWMC Clinical">UWMC Clinical
											<OPTION VALUE="Research">Research
											</SELECT></td>
							<td align="center">
											<SELECT NAME="txtGONewType" CLASS=saveHistory onChange="relate(this.form,0,this.selectedIndex)">
											<OPTION VALUE="">
											<OPTION VALUE="Angion BB3 DGF" >Angion BB3 DGF 
											<OPTION VALUE="Immunosuppressive">Immunosuppressive
											<OPTION VALUE="KPD/Desensitization">KPD/Desensitization
											<OPTION VALUE="Belatacept Conversion">Belatacept Conversion
											<OPTION VALUE="ITN03ST/Random/Withdrawal">ITN03ST/Random/Withdrawal
											<OPTION VALUE="CAPSIL">CAPSIL
											<OPTION VALUE="CareDx Registry">CareDx Registry
											<OPTION VALUE="Hep B prophylaxis">Hep B prophylaxis
											<OPTION VALUE="Hep C Triple Drug Regimen">Hep C Triple Drug Regimen 
											<OPTION VALUE="Hi-Risk CMV">Hi-Risk CMV
											<OPTION VALUE="LET vs VGCV for CMV KTx">LET vs VGCV for CMV KTx
											<OPTION VALUE="Natera Registry">Natera Registry
											<OPTION VALUE="Nephrotoxicity">Nephrotoxicity
											<OPTION VALUE="Novartis CFZ533 Iscalimab">Novartis CFZ533 Iscalimab
											<OPTION VALUE="Phoenix Protocol">Phoenix Protocol
											<OPTION VALUE="Pegasys Monotherapy">Pegasys Monotherapy
											<OPTION VALUE="Pegasys/Ribavirin">Pegasys/Ribavirin
											<OPTION VALUE="Peg-Intron Monotherapy">Peg-Intron Monotherapy
											<OPTION VALUE="Peg-Intron/Ribavirin">Peg-Intron/Ribavirin
											<OPTION VALUE="PROTECT AL">PROTECT AL
											<OPTION VALUE="PROTECT Liver OCS">PROTECT Liver OCS
											<OPTION VALUE="Trulo Registry">Trulo Registry
											<OPTION VALUE="Vitaeris Clazakizumab for CABMR">Vitaeris Clazakizumab for CABMR
											<OPTION VALUE="Other specify">Other specify
											</SELECT>

											<input type=text name="txtGONewOtherType" size=30 maxlength=50></td>

							<td>			1<SELECT NAME="txtGONewMed1" CLASS=saveHistory>
											<OPTION VALUE="">
											</SELECT>

											2<SELECT NAME="txtGONewMed2" CLASS=saveHistory>
											<OPTION VALUE="">
											</SELECT>

											3<SELECT NAME="txtGONewMed3" CLASS=saveHistory>
											<OPTION VALUE="">
											</SELECT>

											4<SELECT NAME="txtGONewMed4" CLASS=saveHistory>
											<OPTION VALUE="">
											</SELECT>
											Other<input type="text" name="txtGONewOtherMed" size=15 maxlength=50>
							<td>	Med1<input type=text name="txtGONewMed1Dose" size=15 maxlength=500>
							Med2<input type=text name="txtGONewMed2Dose" size=15 maxlength=500>
							Med3<input type=text name="txtGONewMed3Dose" size=15 maxlength=500>
							Med4<input type=text name="txtGONewMed4Dose" size=15 maxlength=500>
							Other<input type=text name="txtGONewOtherDose" size=15 maxlength=500></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtGOStartDate<%=objRS1("ProtocolID")%> value=<%=objRS1("StartDate")%> size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name="txtGOStopDate<%=objRS1("ProtocolID")%>"  size=9 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS1("StopDate")%>"></td>
							<td align="center"><%=objRS1("Purpose")%>&nbsp;</td>
							<td align="center"><%=objRS1("Type")%>
							<br /><input type=text name="txtGOOtherType<%=objRS1("ProtocolID")%>" size=25 maxlength=50 value="<%=objRS1("OtherType")%>">&nbsp;
							<%if objRS1("Type")="KPD/Desensitization" then %>
							<br />PI: Dr. Niamh Kieran
							<br />RC: Kelly Yim 8-1562
							<%elseif objRS1("Type")="Belatacept Conversion" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Kelly Yim 8-1562
							<%elseif objRS1("Type")="Everolimus" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Kelly Yim 8-1562
							<br /><font color=red>CLOSED</font>
							<%elseif objRS1("Type")="Eculizumab DGF" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Kelly Yim 8-1562
							<br /><font color=red>CLOSED</font>
							<%elseif objRS1("Type")="QUARK siRNA DGF" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Kelly Yim 8-1562
							<br /><font color=red>CLOSED</font>
							<%elseif objRS1("Type")="LET vs VGCV for CMV KTx" then %>
							<br />PI: Dr. Ajit Limaye
							<%elseif objRS1("Type")="Angion BB3 DGF" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="Vitaeris Clazakizumab for CABMR" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="Novartis CFZ533 Iscalimab" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="Natera Registry" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="Trulo Registry" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="CareDx Registry" then %>
							<br />PI: Dr. Nicolae Leca
							<br />RC: Maria Butiu 8-1562
							<%elseif objRS1("Type")="PROTECT Liver OCS" then %>
							<br />PI: Dr. Ajit Limaye
							<br /><font color=red>CLOSED</font>
							<%elseif objRS1("Type")="CAPSIL" then %>
							<br />PI: Dr. Ajit Limaye
							<%end if %>
							</td>
							<td >
							<% If objRS1("Type")="Immunosuppressive" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											</Select>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%ElseIf objRS1("Type")="CMV prophylaxis" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											</Select>
								<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=18 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%ElseIf objRS1("Type")="Hep B prophylaxis" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
										<%End If%>
									<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%ElseIf objRS1("Type")="Anti-fungal" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Nystatin followed by Clotrimazole" Then Response.Write "Selected"%>>Nystatin followed by Clotrimazole
											<Option <% If objRS1("Med1")="Fluconazole" Then Response.Write "Selected"%>>Fluconazole
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Nystatin followed by Clotrimazole" Then Response.Write "Selected"%>>Nystatin followed by Clotrimazole
											<Option <% If objRS1("Med2")="Fluconazole" Then Response.Write "Selected"%>>Fluconazole
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Nystatin followed by Clotrimazole" Then Response.Write "Selected"%>>Nystatin followed by Clotrimazole
											<Option <% If objRS1("Med3")="Fluconazole" Then Response.Write "Selected"%>>Fluconazole
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Nystatin followed by Clotrimazole" Then Response.Write "Selected"%>>Nystatin followed by Clotrimazole
											<Option <% If objRS1("Med4")="Fluconazole" Then Response.Write "Selected"%>>Fluconazole
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">

							<% Elseif objRS1("Type")="Generic Tacrolimus" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							
							<% Elseif objRS1("Type")="Generic MMF" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select9">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select10">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select11">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select12">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text3">
							
							
							<% Elseif objRS1("Type")="Hi-Risk CMV" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select5">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select6">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select7">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select8">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text2">
							
							
							<% Elseif objRS1("Type")="Nephrotoxicity" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%ElseIf objRS1("Type")="Phoenix Protocol" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%ElseIf objRS1("Type")="Pegasys Monotherapy" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">

							<%ElseIf objRS1("Type")="Pegasys/Ribavirin" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">

							<%ElseIf objRS1("Type")="Peg-Intron Monotherapy" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">

							<%ElseIf objRS1("Type")="Peg-Intron/Ribavirin" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">

                    <%ElseIf objRS1("Type")="Hep C Triple Drug Regimen" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											<Option <% If objRS1("Med1")="Incivek" Then Response.Write "Selected"%>>Incivek
											</Select>
										<%if Len(objRS1("Med2"))>0 Then%>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											<Option <% If objRS1("Med2")="Incivek" Then Response.Write "Selected"%>>Incivek
											</Select>
										<%End If%>
										<%if Len(objRS1("Med3"))>0 Then%>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											<Option <% If objRS1("Med3")="Incivek" Then Response.Write "Selected"%>>Incivek
											</Select>
										<%End If%>
										<%if Len(objRS1("Med4"))>0 Then%>
							4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											<Option <% If objRS1("Med4")="Incivek" Then Response.Write "Selected"%>>Incivek
											</Select>
										<%End If%>
											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=10 maxlength=50 value="<%=objRS1("OtherMed")%>">


                           
							<% Elseif objRS1("Type")="Belatacept Conversion"  Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select1">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select2">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select3">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select4">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text1">
							<% Elseif objRS1("Type")="QUARK siRNA DGF"  Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select21">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select22">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select23">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select24">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text6">
							
							<% Elseif objRS1("Type")="Everolimus"  Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select13">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select14">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select15">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select16">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text4">
							<% Elseif objRS1("Type")="Eculizumab DGF"  Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>" ID="Select17">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>" ID="Select18">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>" ID="Select19">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>" ID="Select20">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>" ID="Text5">
							
							<% Elseif objRS1("Type")="Kidney Desentization" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							
							<% Elseif objRS1("Type")="Other specify" Then%>
							1<Select name="txtGOMed1<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med1")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med1")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med1")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med1")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med1")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med1")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med1")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med1")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med1")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med1")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med1")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med1")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med1")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med1")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med1")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med1")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							2<Select name="txtGOMed2<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med2")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med2")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med2")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med2")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med2")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med2")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med2")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med2")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med2")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med2")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med2")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med2")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med2")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med2")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med2")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med2")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
							3<Select name="txtGOMed3<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med3")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med3")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med3")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med3")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med3")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med3")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med3")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med3")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med3")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med3")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med3")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med3")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med3")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med3")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med3")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med3")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>
								4<Select name="txtGOMed4<%=objRS1("ProtocolID")%>">
											<Option <% If objRS1("Med4")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Med4")="Tacrolimus" Then Response.Write "Selected"%>>Tacrolimus
											<Option <% If objRS1("Med4")="Cyclosporine" Then Response.Write "Selected"%>>Cyclosporine
											<Option <% If objRS1("Med4")="Steroids" Then Response.Write "Selected"%>>Steroids
											<Option <% If objRS1("Med4")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option <% If objRS1("Med4")="MMF" Then Response.Write "Selected"%>>MMF
											<Option <% If objRS1("Med4")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option <% If objRS1("Med4")="Azathioprine" Then Response.Write "Selected"%>>Azathioprine
											<Option <% If objRS1("Med4")="ATG" Then Response.Write "Selected"%>>ATG
											<Option <% If objRS1("Med4")="Anti-IL2" Then Response.Write "Selected"%>>Anti-IL2
											<Option <% If objRS1("Med4")="OKT3" Then Response.Write "Selected"%>>OKT3
											<Option <% If objRS1("Med4")="Ganciclovir" Then Response.Write "Selected"%>>Ganciclovir
											<Option <% If objRS1("Med4")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											<Option <% If objRS1("Med4")="Cytogam" Then Response.Write "Selected"%>>Cytogam
											<Option <% If objRS1("Med4")="Gamimune N 10%" Then Response.Write "Selected"%>>Gamimune N 10%
											<Option <% If objRS1("Med4")="Gammagard SD" Then Response.Write "Selected"%>>Gammagard SD
											<Option <% If objRS1("Med4")="HBIG" Then Response.Write "Selected"%>>HBIG
											<Option <% If objRS1("Med4")="Lamividene" Then Response.Write "Selected"%>>Lamividene
											<Option <% If objRS1("Med4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
											<Option <% If objRS1("Med4")="Interferon" Then Response.Write "Selected"%>>Interferon
											</Select>

											Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							
							
							<%Else%>
							Other<input type=text name="txtGOOtherMed<%=objRS1("ProtocolID")%>" size=20 maxlength=50 value="<%=objRS1("OtherMed")%>">
							<%End If%>
							</td>
							<td>Med1<input type=text name="txtGOMed1Dose<%=objRS1("ProtocolID")%>" size=15 maxlength=500 value="<%=objRS1("Med1Dose")%>">
							Med2<input type=text name="txtGOMed2Dose<%=objRS1("ProtocolID")%>" size=15 maxlength=500 value="<%=objRS1("Med2Dose")%>">
							Med3<input type=text name="txtGOMed3Dose<%=objRS1("ProtocolID")%>" size=15 maxlength=500 value="<%=objRS1("Med3Dose")%>">
							Med4<input type=text name="txtGOMed4Dose<%=objRS1("ProtocolID")%>" size=15 maxlength=500 value="<%=objRS1("Med4Dose")%>">
							Other<input type=text name="txtGOOtherDose<%=objRS1("ProtocolID")%>" size=15 maxlength=500 value="<%=objRS1("OtherDose")%>"></td>
						</tr>
						<%objRS1.MoveNext
						Loop%>

					</table>

					<%'Verify user access rights
					Dim UserRS
					Dim ProtocolAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					ProtocolAccess= UserRS("ProtocolAccess")
					UserRS.Close
					Set UserRS=Nothing

					If ProtocolAccess then%>


					<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
							

					<%end if%>
								

						</form>
                    <%If ProtocolAccess then%>
                    <form target="report" action="../reports/listProtocols.asp" method=post name=frmDisplay>
							Patient on Protocol
							<SELECT NAME="txtType" >
											<OPTION VALUE="">
											<OPTION VALUE="Angion BB3 DGF">Angion BB3 DGF
											<OPTION VALUE="Immunosuppressive">Immunosuppressive
											<OPTION VALUE="KPD/Desensitization">KPD/Desensitization
											<OPTION VALUE="Belatacept Conversion">Belatacept Conversion
											<OPTION VALUE="ITN03ST/Random/Withdrawal">ITN03ST/Random/Withdrawal
											<OPTION VALUE="CAPSIL">CAPSIL
											<OPTION VALUE="CareDx Registry">CareDx Registry
											<OPTION VALUE="CMV Vaccine">CMV Vaccine
											<OPTION VALUE="Hep B prophylaxis">Hep B prophylaxis
											<OPTION VALUE="Hep C Triple Drug Regimen">Hep C Triple Drug Regimen 
											<OPTION VALUE="Hi-Risk CMV">Hi-Risk CMV
											<OPTION VALUE="LET vs VGCV for CMV KTx">LET vs VGCV for CMV KTx
											<OPTION VALUE="Natera Registry">Natera Registry
											<OPTION VALUE="Nephrotoxicity">Nephrotoxicity
											<OPTION VALUE="Novartis CFZ533 Iscalimab">Novartis CFZ533 Iscalimab
											<OPTION VALUE="Phoenix Protocol">Phoenix Protocol
											<OPTION VALUE="Pegasys Monotherapy">Pegasys Monotherapy
											<OPTION VALUE="Pegasys/Ribavirin">Pegasys/Ribavirin
											<OPTION VALUE="Peg-Intron Monotherapy">Peg-Intron Monotherapy
											<OPTION VALUE="Peg-Intron/Ribavirin">Peg-Intron/Ribavirin
											<OPTION VALUE="PROTECT AL">PROTECT AL
											<OPTION VALUE="PROTECT Liver OCS">PROTECT Liver OCS
											<OPTION VALUE="Trulo Registry">Trulo Registry
											<OPTION VALUE="Vitaeris Clazakizumab for CABMR">Vitaeris Clazakizumab for CABMR
											<OPTION VALUE="Other specify">Other specify
											</SELECT>
							<input type=submit name=btnSubmit value="View" ID="Submit13">
							
							</form>	
                       <%end if %> 

				<%	'Close and dereference database objects

					objRS1.Close
					Set objRS1 = Nothing


		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


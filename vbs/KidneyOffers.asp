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

			<tr>



				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objCmd
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
                    Dim apptDt
                    Dim sql
                    Dim MindRS
                    Dim conn_mind
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function



				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				If Request.Form("Action") = "Update" Then
						adCmdText = 1
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.KDonorOffers ", oConn, 1, 3

				    Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.KDonorOffers SET "

					'Add the value to the SQL string
					strSQL = strSQL & "UNOSID = '"& Cstr(Request.Form("txtUNOSID"&objRS1("OfferID")))&"'"
					
					If Len(Request.Form("txtXClampDate"&objRS1("OfferID")))=0 Then
						strSQL = strSQL & ", XClampDate = Null"
					Else
						strSQL = strSQL & ", XClampDate = '"& Cstr(Request.Form("txtXClampDate"&objRS1("OfferID")))&"'"
					End If
					
					strSQL = strSQL & ", Facility = '"& Cstr(newstr(Request.Form("txtFacility"&objRS1("OfferID"))))&"'"
					strSQL = strSQL & ", ABO = '"& Cstr(newstr(Request.Form("txtABO"&objRS1("OfferID"))))&"'"
					strSQL = strSQL & ", KDPI = '"& Cstr(newstr(Request.Form("txtKDPI"&objRS1("OfferID"))))&"'"
					strSQL = strSQL & ", DonorType = '"& Cstr(newstr(Request.Form("txtDonorType"&objRS1("OfferID"))))&"'"
					If Len(Request.Form("txtAge"&objRS1("OfferID")))>0 then
					strSQL = strSQL & ", Age = '"& Cint(Request.Form("txtAge"&objRS1("OfferID")))&"'"
					Else
					strSQL = strSQL & ", Age = Null"
					End If
					strSQL = strSQL & ", Gender = '"& Cstr(Request.Form("txtGender"&objRS1("OfferID")))&"'"
                    If Len(Request.Form("txtMatchID"&objRS1("OfferID")))>0 then
                    strSQL = strSQL & ", MatchID = '"& Cstr(Request.Form("txtMatchID"&objRS1("OfferID")))&"'"
					Else
					strSQL = strSQL & ", MatchID = Null"
					End If
					strSQL = strSQL & ", RKidneyPlace = '"& Cstr(newstr(Request.Form("txtRKidneyPlace"&objRS1("OfferID"))))&"'"
                    strSQL = strSQL & ", LKidneyPlace = '"& Cstr(newstr(Request.Form("txtLKidneyPlace"&objRS1("OfferID"))))&"'"
                    strSQL = strSQL & ", Sequence = '"& Cstr(newstr(Request.Form("txtSequence"&objRS1("OfferID"))))&"'"
                    strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("OfferID"))))&"'"
                    strSQL = strSQL & ", SeqRPlace = '"& Cstr(newstr(Request.Form("txtSeqRPlace"&objRS1("OfferID"))))&"'"
                    strSQL = strSQL & ", SeqLPlace = '"& Cstr(newstr(Request.Form("txtSeqLPlace"&objRS1("OfferID"))))&"'"
                    
				    'Set the Where clause
					strSQL = strSQL & " Where (OfferID =" & objRS1("OfferID")&") "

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
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
						
						If Len(Request.Form("txtNewUNOSID"))>0 then
						        'Start building the SQL string

						        strInsert = "Insert into max_adm.KDonorOffers (UNOSID"
						        strValues = "Values ('" &CStr(Request.Form("txtNewUNOSID"))  & "' "

						        'Add the value if present
						        If Len(Request.Form("txtNewXClampDate"))>0 Then
						        strInsert = strInsert & ", XClampDate"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewXClampDate"))&"' "
						        End If

						        If Len(Request.Form("txtNewAge"))>0 Then
						        strInsert = strInsert & ", Age"
						        strValues = strValues &", '"&Cint(Request.Form("txtNewAge"))&"' "
						        End If
						        
						        
						        If Len(Request.Form("txtNewMatchID"))>0 Then
						        strInsert = strInsert & ", MatchID"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewMatchID"))&"' "
						        End If

						        If Len(Request.Form("txtNewFacility"))>0 Then
						        strInsert = strInsert & ", Facility"
						        strValues = strValues &", '"&Cstr(newstr(Request.Form("txtNewFacility")))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewABO"))>0 Then
						           strInsert = strInsert & ", ABO"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewABO"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewKDPI"))>0 Then
						           strInsert = strInsert & ", KDPI"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewKDPI"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewGender"))>0 Then
						        strInsert = strInsert & ", Gender"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewGender"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewDonorType"))>0 Then
						        strInsert = strInsert & ", DonorType"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewDonorType"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewRKidneyPlace"))>0 Then
						        strInsert = strInsert & ", RKidneyPlace"
						        strValues = strValues &", '"&Cstr(newstr(Request.Form("txtNewRKidneyPlace")))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewLKidneyPlace"))>0 Then
						        strInsert = strInsert & ", LKidneyPlace"
						        strValues = strValues &", '"&Cstr(newstr(Request.Form("txtNewLKidneyPlace")))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewSequence"))>0 Then
						        strInsert = strInsert & ", Sequence"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewSequence"))&"' "
						        End If
						        
						        
						        If Len(Request.Form("txtNewSeqRPlace"))>0 Then
						        strInsert = strInsert & ", SeqRPlace"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewSeqRPlace"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewSeqLPlace"))>0 Then
						        strInsert = strInsert & ", SeqLPlace"
						        strValues = strValues &", '"&Cstr(Request.Form("txtNewSeqLPlace"))&"' "
						        End If
						        
						        If Len(Request.Form("txtNewComments"))>0 Then
						        strInsert = strInsert & ", Comments"
						        strValues = strValues &", '"&Cstr(newstr(Request.Form("txtNewComments")))&"' "
						        End If

						        'Create the command object
						        Set objCmd = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd.ActiveConnection = oConn
						        objCmd.CommandText = strInsert &") "& strValues &")"
						        objCmd.CommandType = adCmdText

						        'Execute the command
						        objCmd.Execute
						
						End If
	
				End If		
					%>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" ID="Table1">
					<tr>
						<td ><font color="#191995" size=3><b>Review of Deceased Kidney Donor Offers</b></font></td>
					</tr>
					
					</table>
					
					<form action=KidneyOffers.asp method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<input type=submit name=btnSubmit value="Save">
					<Input Type="reset" Value="Reset">
					
					<%	Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						 strSQL = "Select * from max_adm.KDonorOffers order by XClampDate desc, UNOSID "
						 						
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<TD bgcolor="#dbdbdb" align="center"><font size="-1"><b>UNOS ID<font color="Red">*</font></TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Match ID</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>XClamp Date</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b>Medical facility</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Age</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Gender</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>ABO</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Donor Type</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>KDPI</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>UW Sequence</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>R Placement</TD>
						<TD  bgcolor="#dbdbdb" align="center"><font size="-1"><b>L Placement</TD>
						<td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</TD>
						<TR>
						<TD align="center"><font size="-2"><input type=text name="txtNewUNOSID" maxlength=10 size=7 >&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewMatchID" maxlength=10 size=7 >&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewXClampDate" onBlur="validate_date(this,'XClamp Date')" maxlength=10 size=8 >&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewFacility" maxlength=100 size=15 >&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewAge" maxlength=10 size=2 />&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewGender" maxlength=5 size=2 >&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewABO" maxlength=5 size=2 >&nbsp; </TD>
						<TD align="center"><font size="-2"><Select name=txtNewDonorType >
											<Option >
											<Option >SCD
											<Option >DCD
											<Option >ECD
											<Option >DCD&ECD
											<Option >Ped-SCD
											<Option >Ped-DCD
											<Option >Ped-ECD
											</Select>&nbsp;</TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewKDPI" maxlength=10 size=2 />%</TD>
						<TD align="center"><font size="-2"><input type=text name="txtNewSequence" maxlength=50 size=4 >&nbsp; </TD>
						<TD align="center"><font size="-2"><Select name=txtNewRKidneyPlace >
											<Option >
											<Option >UW
											<Option >SWH
											<Option >VM
											<Option >Spokane
											<Option >Export
											</Select><br />Sequence:<input type=text name="txtNewSeqRPlace" maxlength=10 size=3 > </TD>
						<TD align="center"><font size="-2"><Select name=txtNewLKidneyPlace >
											<Option >
											<Option >UW
											<Option >SWH
											<Option >VM
											<Option >Spokane
											<Option >Export
											</Select><br />Sequence:<input type=text name="txtNewSeqLPlace" maxlength=10 size=3 ></TD>
						<TD align="center"><font size="-2"><textarea rows=3 cols=30 name=txtNewComments></textarea></TD>
						</TR>
						<%Do While not objRS.EOF		
						%>

						<TR>
						<TD align="center"><font size="-2"><input type=text name="txtUNOSID<%=objRS("OfferID")%>" maxlength=10 size=7 value="<%=objRS("UNOSID")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtMatchID<%=objRS("OfferID")%>" maxlength=10 size=7 value=<%=objRS("MatchID")%>>&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtXClampDate<%=objRS("OfferID")%>" onBlur="validate_date(this,'XClamp Date')"  maxlength=10 size=8 value="<%=objRS("XClampDate")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtFacility<%=objRS("OfferID")%>" maxlength=100 size=15 value="<%=objRS("Facility")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtAge<%=objRS("OfferID")%>" maxlength=10 size=2 value=<%=objRS("Age")%>>&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtGender<%=objRS("OfferID")%>" maxlength=5 size=2 value="<%=objRS("Gender")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><input type=text name="txtABO<%=objRS("OfferID")%>" maxlength=5 size=2 value="<%=objRS("ABO")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><Select name="txtDonorType<%=objRS("OfferID")%>" >
											<Option <% If objRS("DonorType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DonorType")="SCD" Then Response.Write "Selected"%>>SCD
											<Option <% If objRS("DonorType")="DCD" Then Response.Write "Selected"%>>DCD
											<Option <% If objRS("DonorType")="ECD" Then Response.Write "Selected"%>>ECD
											<Option <% If objRS("DonorType")="DCD&ECD" Then Response.Write "Selected"%>>DCD&ECD
											<Option <% If objRS("DonorType")="Ped-SCD" Then Response.Write "Selected"%>>Ped-SCD
											<Option <% If objRS("DonorType")="Ped-DCD" Then Response.Write "Selected"%>>Ped-DCD
											<Option <% If objRS("DonorType")="Ped-ECD" Then Response.Write "Selected"%>>Ped-ECD
											</Select></TD>
						<TD align="center"><font size="-2"><input type=text name="txtKDPI<%=objRS("OfferID")%>" maxlength=5 size=2 value="<%=objRS("KDPI")%>">%</TD>
						<TD align="center"><font size="-2"><input type=text name="txtSequence<%=objRS("OfferID")%>" maxlength=50 size=4 value="<%=objRS("Sequence")%>">&nbsp; </TD>
						<TD align="center"><font size="-2"><Select name="txtRKidneyPlace<%=objRS("OfferID")%>" >
											<Option <% If objRS("RKidneyPlace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("RKidneyPlace")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("RKidneyPlace")="SWH" Then Response.Write "Selected"%>>SWH
											<Option <% If objRS("RKidneyPlace")="VM" Then Response.Write "Selected"%>>VM
											<Option <% If objRS("RKidneyPlace")="Spokane" Then Response.Write "Selected"%>>Spokane
											<Option <% If objRS("RKidneyPlace")="Export" Then Response.Write "Selected"%>>Export
											</Select><br />Sequence:<input type=text name="txtSeqRPlace<%=objRS("OfferID")%>" maxlength=10 size=3 value="<%=objRS("SeqRPlace")%>"></TD>
						<TD align="center"><font size="-2"><Select name="txtLKidneyPlace<%=objRS("OfferID")%>" >
											<Option <% If objRS("LKidneyPlace")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("LKidneyPlace")="UW" Then Response.Write "Selected"%>>UW
											<Option <% If objRS("LKidneyPlace")="SWH" Then Response.Write "Selected"%>>SWH
											<Option <% If objRS("LKidneyPlace")="VM" Then Response.Write "Selected"%>>VM
											<Option <% If objRS("LKidneyPlace")="Spokane" Then Response.Write "Selected"%>>Spokane
											<Option <% If objRS("LKidneyPlace")="Export" Then Response.Write "Selected"%>>Export
											</Select><br />Sequence:<input type=text name="txtSeqLPlace<%=objRS("OfferID")%>" maxlength=10 size=3 value="<%=objRS("SeqLPlace")%>"></TD>
						<TD align="center"><font size="-2"><textarea rows=3 cols=30 name="txtComments<%=objRS("OfferID")%>"><%=objRS("Comments")%></textarea></TD>
						</TR>
							<%
												        
							objRS.MoveNext
							Loop%>

						</table>

                    </form>

					<%objRS.Close
					Set objRS = Nothing
                    
                	oConn.Close
					Set oConn = Nothing
		%>


					</td>
			</tr>
		</table>
	</body>

</html>


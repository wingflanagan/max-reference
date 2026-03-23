<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
		
		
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
		if (emptyvalidation(txtStartTreatDate,"The New Start Date is empty")==false) {txtStartTreatDate.focus(); return false;};
		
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


function PopulateDueDate(thisdate){
    var dropdown = document.getElementById("idNewDueWeeks");
    var field = document.getElementById("idNewDueDate");
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks") 
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }
   
function ChangeDueDate(thisdate, id){
    var dropdown = document.getElementById('idDueWeeks'+id);
    var field = document.getElementById('idDueDate'+id);
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks") 
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }

</SCRIPT>	


		
	</head>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim myMail
					Dim objRS2
					Dim adParamInput
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objRS3
					
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					
				    Dim sql
				    
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Dim UserRS
                    Dim UserRS1
                    Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE Inactive=0 and EmployeeLogin = '" &Session("user_id")& "'")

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


' *******************************************************************************************************
' * Step1: Display the Dialysis data of a selected patient
' *******************************************************************************************************
			'Set required variables
		    adCmdText = 1
			
	If Request.Form("btnSubmit") = "Mild - MPx1 - no Taper" Then
					
				    If Len(Request.Form("txtStartTreatDate"))>0 then
					
					Response.Write "<font color=red><b>Mild - MPx1 - no Taper TREATMENT ENTERED, PLEASE DOUBLE CHECK</b><br><br></font>"
					
				    
					oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','1000mg',1,'One dose')")
			    										
					         If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments, CurrentWeight,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If  
					
					Else
					
					    response.write "<font color=red>PLEASE ENTER TREATMENT START DATE FIRST</font><br>"
					
					End IF
					
	End If	
	
	If Request.Form("btnSubmit") = "Moderate - MPx2 - Viral Taper" Then
					
				    If Len(Request.Form("txtStartTreatDate"))>0 then
					
					Response.Write "<font color=red><b>Moderate - MPx2 - Viral Taper TREATMENT ENTERED, PLEASE DOUBLE CHECK</b><br><br></font>"
					
				    
					oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','1000mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','500mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+2&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','50mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','40mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+7&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','30mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+7&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+9&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+9&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+14&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Daily')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+14&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+19&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','15mg',1,'Daily')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+19&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','10mg',1,'Daily')")
			    										
					
					
				                 If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments, CurrentWeight,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If  
			    	    
					
					Else
					
					    response.write "<font color=red>PLEASE ENTER TREATMENT START DATE FIRST</font><br>"
					
					End IF
					
	End If	
	
	If Request.Form("btnSubmit") = "Moderate - MPx2 - no Viral Taper" Then
					
				    If Len(Request.Form("txtStartTreatDate"))>0 then
					
					Response.Write "<font color=red><b>Moderate - MPx2 - no Viral Taper TREATMENT ENTERED, PLEASE DOUBLE CHECK</b><br><br></font>"
					
				    
					oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','1000mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','500mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+2&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','50mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','30mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+7&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Twice a day')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+7&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+9&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Daily')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+9&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','10mg',1,'Daily')")
			    										
					
					               If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments, CurrentWeight,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If  
			    	    
					
					Else
					
					    response.write "<font color=red>PLEASE ENTER TREATMENT START DATE FIRST</font><br>"
					
					End IF
					
	End If	
	
	If Request.Form("btnSubmit") = "Mod-Sev - MP - IV Taper" Then
					
				    If Len(Request.Form("txtStartTreatDate"))>0 then
					
					Response.Write "<font color=red><b>Mod-Sev - MP - IV Taper TREATMENT ENTERED, PLEASE DOUBLE CHECK</b><br><br></font>"
					
				    
					oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','1000mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+1&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','500mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+2&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+2&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','400mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+3&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','300mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+4&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+4&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','200mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','100mg',1,'One dose')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+6&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Daily')")
			    										
					
					             If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments, CurrentWeight,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If  
					
					Else
					
					    response.write "<font color=red>PLEASE ENTER TREATMENT START DATE FIRST</font><br>"
					
					End IF
					
	End If	
	
	If Request.Form("btnSubmit") = "Mod-Sev - rATGx5" Then
					
				    If Len(Request.Form("txtStartTreatDate"))>0 and Len(Request.Form("txtCurrentWeight"))>0 then
				    
					
					Dim MPDose
				    MPDose=Round(CDbl(Request.Form("txtCurrentWeight"))/5,0)*5
					
					Response.Write "<font color=red><b>Mod-Sev - rATGx5 TREATMENT ENTERED, PLEASE DOUBLE CHECK</b><br><br></font>"
					
				    
					oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,StopDate,StoppedBy,Immuno,Dose,AR,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&CDate(Request.Form("txtStartTreatDate"))+5&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Methylpred','"&MPDose&"mg',1,'Daily')")
			    	oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	" VALUES ("&Request.QueryString("ID")&",'Steroid','"&CDate(Request.Form("txtStartTreatDate"))+6&"','"& Cstr(UserRS("UserName"))&" "&Date&"','Pred','20mg',1,'Daily')")
			    										
					
					         If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments, CurrentWeight,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,TreatmtName,LastChangeBy,LastChange, TreatComments,PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"&Cstr(Request.Form("btnSubmit"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If    	
			    	 
					Else
					
					    response.write "<font color=red>PLEASE ENTER TREATMENT START DATE AND CURRENT WEIGHT FIRST</font><br>"
					
					End IF
					
	End If	
			
	If Request.Form("btnSubmit") = "Save" Then
			
		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category in ('Antibody','Steroid')", oConn, 1, 3
			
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

					If Request.Form("chkNewAntibodyAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntibodyFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntibodyFrequency"))&"' "
					End If

					If Request.Form("chkNewAntibodyMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					
					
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
				
				
			        If Len(Request.Form("txtStartTreatDate"))>0 then
			        
			        
			                If Len(Request.Form("txtCurrentWeight"))>0 then 
				                oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,LastChangeBy,LastChange, TreatComments, CurrentWeight, PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"& Cdbl(Request.Form("txtCurrentWeight"))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         Else
        			            oConn.Execute("INSERT INTO ImmunoRejectionPlan (PatientID,StartTreatDate,LastChangeBy,LastChange, TreatComments, PerMD)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'"&Cstr(Request.Form("txtStartTreatDate"))&"','"& Cstr(UserRS("UserName"))&"', '"&Now()&"','"&Cstr(newstr(Request.Form("txtNewTreatComments")))&"','"&Cstr(Request.Form("txtPerMD"))&"')")
        			         End If  
			        
			        End If    
		
			
	End If	
	
	'Email PCCs about rejection treatment plan
	If Request.Form("btnSubmit") = "Mild - MPx1 - no Taper" or Request.Form("btnSubmit") = "Moderate - MPx2 - Viral Taper" or Request.Form("btnSubmit") = "Moderate - MPx2 - no Viral Taper" or Request.Form("btnSubmit") = "Mod-Sev - MP - IV Taper" or Request.Form("btnSubmit") = "Mod-Sev - rATGx5" or Request.Form("btnSubmit") = "Save" Then
	    If Len(Request.Form("txtStartTreatDate"))>0 then
	                             Set myMail=CreateObject("CDO.Message")
							    myMail.Subject="You have a message in MAX"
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
							    myMail.HTMLBody=" Post-transplant liver patient "&newstr(objRS2("Lastname"))&", "&objRS2("Firstname")&" U"&objRS2("HospitalNum")&" is s/p treatment for rejection. Please schedule pharmacist follow up visit in post-liver clinic on the same day as next scheduled MD visit. Appointment may be either before or after MD visit."
							    myMail.To = "gibbok@u.washington.edu; xiec@uw.edu; boyerjen@u.washington.edu; tmow@u.washington.edu; dlpectol@u.washington.edu"

							    myMail.Send
							    set myMail=nothing
	    
	    End If
	End IF%>	
	
	                <font face="Arial Black">Treatment Plan for Acute Rejection</font>
                    
                    
                    <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from ImmunoRejectionPlan Where (PatientID =" & Request.QueryString("ID")&")  order by StartTreatDate desc", oConn, 1, 3
					%>
                    
                    
					         <form onsubmit="return formvalidation(this)" action="NewTreatRejectionPlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
                    
					        New Treatment Start Date<font color="Red">*</font>:
					        <input type=text name=txtStartTreatDate size=9 onBlur="validate_date(this,'Treatment Start Date')" maxlength=10>
					        &nbsp; &nbsp; &nbsp;Per attending orders: 
					            <%
					           					            
					            Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings where Inactive=0 ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMD">
								<option></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option >
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
					        
                    <br /> 
                    <br />
                   <input type=submit name=btnSubmit value="Mild - MPx1 - no Taper">
                   <input type=submit name=btnSubmit value="Moderate - MPx2 - Viral Taper">
                   <br /><br />
                   <input type=submit name=btnSubmit value="Moderate - MPx2 - no Viral Taper">
                   <input type=submit name=btnSubmit value="Mod-Sev - MP - IV Taper">
                   <br /><br />
				   <input type=submit name=btnSubmit value="Mod-Sev - rATGx5"> 
				   <%if not objRS.EOF then %>
				   with current weight: <input type=text name=txtCurrentWeight size=9 value="<%=objRS("CurrentWeight")%>" maxlength=10>kg
				   <%Else %>	
				   with current weight: <input type=text name=txtCurrentWeight size=9  maxlength=10>kg
				   <%end If %>	   
					<br />	 
					<br />   
                             <b>Comments:</b><textarea rows=5 cols=75 name="txtNewTreatComments"></textarea>   	    
					<br />	
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Frequency</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Induction</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">Maint.</td>
							<td align="center" width="6%" bgcolor="#dbdbdb">AR</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						
						<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antibody'   order by StartDate Desc" , oConn, 1, 3%>
					
						<tr><td colspan="8"><font face="Arial Black">Antibodies</font></td>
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
											<Option value="Eculizumab">Eculizumab
											</Select>
											</td>
						
							<td align="center"><Select name=txtNewAntibodyFrequency>
											<Option value="">
											<Option value="One dose">One dose
											<Option value="Daily">Daily
											<Option value="Daily AM">Daily AM
											<Option value="Daily PM">Daily PM
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option >Every 8 hours
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="Monthly">Monthly
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
						
							<td align="center"><input type=text name="txtNewAntibodyDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyInd value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntibodyAR value=1></td>
							<td align="center"><input type=text name="txtNewAntibodyComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %><tr>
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
							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
						
						</tr>
						<tr>    <td colspan="7"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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

						<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Steroid'   order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="8"><font face="Arial Black">Steroids</font></td>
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
											<Option value="Daily AM">Daily AM
											<Option value="Daily PM">Daily PM
											<Option >Twice a day
											<Option >Twice a week
											<Option >Three times a day
											<Option >Three times a week
											<Option >Every 8 hours
											<Option value="Every 12 hours">Every 12 hours
											<Option >Four times a day
											<Option >Every other day
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="Monthly">Monthly
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							<td align="center"><input type=text name="txtNewSteroidDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewSteroidInd value=1></td>
							<td align="center"><input type=checkbox name=chkNewSteroidMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewSteroidAR value=1></td>
							<td align="center"><input type=text name="txtNewSteroidComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %><tr>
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
							<td align="center"><% If objRS1("Maint") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><% If objRS1("AR") then Response.Write "<font face=Wingdings size=+2>ü</font>"%>&nbsp;</td>
							<td align="center"><input type=text name="txtComment<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33></td>
						
						</tr>
						<tr>    <td colspan="7"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
						Loop%>
						
                        <tr>
						<td colspan= "8" align ="center"><input type="button" value="Change Entries" onClick="window.location.href='../patient/changeImmunosup.asp?ID=<%=Request.QueryString("ID")%>' " >	</td>
						</tr>
						
					<%objRS1.Close
					Set objRS1 = Nothing%>
					
					
					
					</Table>	
					
						            
					        
        					         
					        <hr color="#191995">
        						               
					        <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						        <tr>
							        <td><%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save" >
								        <Input Type="reset" Value="Reset" >
								        <%end if %></td>
							      
								        </form></td>
        						
						        </tr>
					        </table>

				    <%
				
				
					'Close and dereference database objects

					
					objRS.Close
					Set objRS = Nothing
					
	

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		UserRS.Close
		Set UserRS=Nothing
		
		UserRS1.Close
		Set UserRS1=Nothing

      
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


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
		if (emptyvalidation(txtStartMaintPlan,"The New Start Date is empty")==false) {txtStartMaintPlan.focus(); return false;};
		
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
					Dim objRS2
					Dim objRS3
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
                    Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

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
			
	

                    'Adjust med1 in Immuno meds screen
                                        
                    If Len(Request.Form("txtMed1"))>0 and Len(Request.Form("txtMed1Dose"))>0 then
                    
                            Dim Med1Category
                            If Request.Form("txtMed1")="Pred" then Med1Category = "Steroid"
                            If Request.Form("txtMed1")="AZA" or Request.Form("txtMed1")="Leflunomide" or Request.Form("txtMed1")="MMF" or Request.Form("txtMed1")="Myfortic" then Med1Category = "Antimetabolite"
                            If Request.Form("txtMed1")="Tac" or Request.Form("txtMed1")="Tac XR" or Request.Form("txtMed1")="CSA (Modified)" or Request.Form("txtMed1")="Sirolimus" or Request.Form("txtMed1")="Everolimus" then Med1Category = "TCell Inhibitor"
                            
                            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                    objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Immuno = '"&Request.Form("txtMed1")&"' and StopDate is NULL ", oConn, 1, 3
			                        If not objRS1.EOF then
        			                
			                            oConn.Execute("UPDATE Immunosup SET StopDate='"&Request.Form("txtStartMaintPlan")&"',StoppedBy='"& Cstr(UserRS("UserName"))&" "&Date&"' " & _
			    	                    " WHERE (ImmunoID =" & objRS1("ImmunoID")&")")
        			                
			                        End If
        			                
			                            oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	                    " VALUES ("&Request.QueryString("ID")&",'"&Med1Category&"','"&Request.Form("txtStartMaintPlan")&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Request.Form("txtMed1")&"','"&Request.Form("txtMed1Dose")&"',1,'"&Request.Form("txtMed1Freq")&"')")
        			    	
        			           objRS1.Close
				               Set objRS1 = Nothing     
			
                    End If
                    
                     'Adjust Med2 in Immuno meds screen
                                        
                    If Len(Request.Form("txtMed2"))>0 and Len(Request.Form("txtMed2Dose"))>0 then
                    
                            Dim Med2Category
                            If Request.Form("txtMed2")="Pred" then Med2Category = "Steroid"
                            If Request.Form("txtMed2")="AZA" or Request.Form("txtMed2")="Leflunomide" or Request.Form("txtMed2")="MMF" or Request.Form("txtMed2")="Myfortic" then Med2Category = "Antimetabolite"
                            If Request.Form("txtMed2")="Tac" or Request.Form("txtMed2")="Tac XR" or Request.Form("txtMed2")="CSA (Modified)" or Request.Form("txtMed2")="Sirolimus" or Request.Form("txtMed2")="Everolimus" then Med2Category = "TCell Inhibitor"
                            
                            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                    objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Immuno = '"&Request.Form("txtMed2")&"' and StopDate is NULL ", oConn, 1, 3
			                        If not objRS1.EOF then
        			                
			                            oConn.Execute("UPDATE Immunosup SET StopDate='"&Request.Form("txtStartMaintPlan")&"',StoppedBy='"& Cstr(UserRS("UserName"))&" "&Date&"' " & _
			    	                    " WHERE (ImmunoID =" & objRS1("ImmunoID")&")")
        			                
			                        End If
        			                
			                            oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	                    " VALUES ("&Request.QueryString("ID")&",'"&Med2Category&"','"&Request.Form("txtStartMaintPlan")&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Request.Form("txtMed2")&"','"&Request.Form("txtMed2Dose")&"',1,'"&Request.Form("txtMed2Freq")&"')")
        			    	
        			           objRS1.Close
				               Set objRS1 = Nothing     
			
                    End If
                    
                    'Adjust Med3 in Immuno meds screen
                                        
                    If Len(Request.Form("txtMed3"))>0 and Len(Request.Form("txtMed3Dose"))>0 then
                    
                            Dim Med3Category
                            If Request.Form("txtMed3")="Pred" then Med3Category = "Steroid"
                            If Request.Form("txtMed3")="AZA" or Request.Form("txtMed3")="Leflunomide" or Request.Form("txtMed3")="MMF" or Request.Form("txtMed3")="Myfortic" then Med3Category = "Antimetabolite"
                            If Request.Form("txtMed3")="Tac" or Request.Form("txtMed3")="Tac XR" or Request.Form("txtMed3")="CSA (Modified)" or Request.Form("txtMed3")="Sirolimus" or Request.Form("txtMed3")="Everolimus" then Med3Category = "TCell Inhibitor"
                            
                            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		                    objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Immuno = '"&Request.Form("txtMed3")&"' and StopDate is NULL ", oConn, 1, 3
			                        If not objRS1.EOF then
        			                
			                            oConn.Execute("UPDATE Immunosup SET StopDate='"&Request.Form("txtStartMaintPlan")&"',StoppedBy='"& Cstr(UserRS("UserName"))&" "&Date&"' " & _
			    	                    " WHERE (ImmunoID =" & objRS1("ImmunoID")&")")
        			                
			                        End If
        			                
			                            oConn.Execute("INSERT INTO Immunosup (PatientID,Category,StartDate,StartedBy,Immuno,Dose,Maint,Frequency)" & _
			    	                    " VALUES ("&Request.QueryString("ID")&",'"&Med3Category&"','"&Request.Form("txtStartMaintPlan")&"','"& Cstr(UserRS("UserName"))&" "&Date&"','"&Request.Form("txtMed3")&"','"&Request.Form("txtMed3Dose")&"',1,'"&Request.Form("txtMed3Freq")&"')")
        			    	
        			           objRS1.Close
				               Set objRS1 = Nothing     
			
                    End If

			
	

If Request.Form("btnSubmit") = "Save Only Immuno" Then   			
			
			Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and Category in ('Antimetabolite','Steroid','TCell Inhibitor')", oConn, 1, 3
			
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
					
					If Request.Form("chkNewSteroidAR")=1 Then
						strInsert = strInsert & ", AR"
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

					If Request.Form("chkNewTCellAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewTCellFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellFrequency"))&"' "
					End If

					If Request.Form("chkNewTCellMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					
					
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

					If Request.Form("chkNewAntimetAR")=1 Then
						strInsert = strInsert & ", AR"
						strValues = strValues &", 1"
					End If

					If Len(Request.Form("txtNewAntimetFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetFrequency"))&"' "
					End If

					If Request.Form("chkNewAntimetMaint")=1 Then
						strInsert = strInsert & ", Maint"
						strValues = strValues &", 1"
					End If

					
					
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
			 
	
	End If
			
	If Request.Form("btnSubmit") = "Save" Then
			
		If Len(Request.Form("txtStartMaintPlan"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into ImmunoMaintPlan (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", LastMaintDate"
					strValues = strValues &", '" &Now()&"' "
					
					strInsert = strInsert & ", StartMaintPlan"
					strValues = strValues &", '" & FormatDateTime(CDate(Request.Form("txtStartMaintPlan")),2)&"' "

					strInsert = strInsert & ", LastChangeBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&"' "
					
					strInsert = strInsert & ", MaintPlanName"
					strValues = strValues &", '"&Request.Form("txtMaintPlanName")&"' "
					

					strInsert = strInsert & ", Med1"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1"))&"' "
					
					strInsert = strInsert & ", Med1Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Goal"))&"' "
					
					strInsert = strInsert & ", Med1Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Dose"))&"' "
					
					strInsert = strInsert & ", Med1Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed1Freq"))&"' "
					
                    strInsert = strInsert & ", Med2"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2"))&"' "
					
					strInsert = strInsert & ", Med2Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Goal"))&"' "
					
					strInsert = strInsert & ", Med2Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Dose"))&"' "
					
					strInsert = strInsert & ", Med2Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed2Freq"))&"' "
					
                    strInsert = strInsert & ", Med3"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3"))&"' "
					
					strInsert = strInsert & ", Med3Goal"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Goal"))&"' "
					
                    strInsert = strInsert & ", Med3Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Dose"))&"' "
					
					strInsert = strInsert & ", Med3Freq"
					strValues = strValues &", '" & Cstr(Request.Form("txtMed3Freq"))&"' "
					
                    strInsert = strInsert & ", PerMD"
					strValues = strValues &", '" & Cstr(Request.Form("txtPerMD"))&"' "
					
					strInsert = strInsert & ", MaintPlanRationale"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtMaintPlanRationale")))&"' "

                    strInsert = strInsert & ", PredTaperPlan"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtPredTaperPlan")))&"' "

					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

			Else
			        response.write "<font color=red>PLEASE ENTER MAINTENANCE PLAN START DATE</font><br>"
			        
			End If 
			
	End If	%>	
	
	                <font face="Arial Black">Revise Maintenance Dose Plan</font>
                    
                    <form onsubmit="return formvalidation(this)" action="Roadmap.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
                    
                    <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from ImmunoMaintPlan Where (PatientID =" & Request.QueryString("ID")&")  order by LastMaintDate desc", oConn, 1, 3
					%>
                    
                 	
					<%if not objRS.EOF then %> 
					
						         
					        <hr>
					        
					        <b>Current Plan</b>
					     
					    <br />
					    <br /><i>Last updated on: <%=objRS("LastMaintDate")%> by <%=objRS("LastChangeBy") %></i> 
					    
					     <br />
					     <br />
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
					    <tr>
					        <td width="20%" align="center"  ><input type=radio name=txtMaintPlanName value="None" <%If objRS("MaintPlanName")="None" Then Response.Write "CHECKED"%>  >None</td>
					        <td width="20%" align="center"  >Medication</td>
					        
					        <td width="20%" align="center"  >Goal level</td>
					    </tr>    
						<tr>
							<td align="center"  ><input type=radio name=txtMaintPlanName value="Monotherapy" <%If objRS("MaintPlanName")="Monotherapy" Then Response.Write "CHECKED"%>  >Monotherapy</td>
							<td align="center"  ><Select name="txtMed1">
											<Option value="" <%If objRS("Med1")="" Then Response.Write "Selected"%>>
											<Option value="AZA" <%If objRS("Med1")="AZA" Then Response.Write "Selected"%>>AZA
											<Option value="CSA (Modified)" <%If objRS("Med1")="CSA (Modified)" Then Response.Write "Selected"%>>CSA (Modified)
											<Option value="Everolimus" <%If objRS("Med1")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option value="Leflunomide" <%If objRS("Med1")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option value="MMF" <%If objRS("Med1")="MMF" Then Response.Write "Selected"%>>MMF
											<Option value="Myfortic" <%If objRS("Med1")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option value="Pred" <%If objRS("Med1")="Pred" Then Response.Write "Selected"%>>Pred
											<Option value="Sirolimus" <%If objRS("Med1")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option value="Tac" <%If objRS("Med1")="Tac" Then Response.Write "Selected"%>>Tac
											<Option value="Tac XR" <%If objRS("Med1")="Tac XR" Then Response.Write "Selected"%>>Tac XR
											</Select></td>
										
							<td align="center"  ><input type=text name="txtMed1Goal" size=9  maxlength=50 value="<%=objRS("Med1Goal")%>"></td>
						</tr>
					    <tr>
							<td align="center"  ><input type=radio name=txtMaintPlanName value="Dual Therapy" <%If objRS("MaintPlanName")="Dual Therapy" Then Response.Write "CHECKED"%>  >Dual Therapy</td>
							<td align="center"  ><Select name="txtMed2">
											<Option value="" <%If objRS("Med2")="" Then Response.Write "Selected"%>>
											<Option value="AZA" <%If objRS("Med2")="AZA" Then Response.Write "Selected"%>>AZA
											<Option value="CSA (Modified)" <%If objRS("Med2")="CSA (Modified)" Then Response.Write "Selected"%>>CSA (Modified)
											<Option value="Everolimus" <%If objRS("Med2")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option value="Leflunomide" <%If objRS("Med2")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option value="MMF" <%If objRS("Med2")="MMF" Then Response.Write "Selected"%>>MMF
											<Option value="Myfortic" <%If objRS("Med2")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option value="Pred" <%If objRS("Med2")="Pred" Then Response.Write "Selected"%>>Pred
											<Option value="Sirolimus" <%If objRS("Med2")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option value="Tac" <%If objRS("Med2")="Tac" Then Response.Write "Selected"%>>Tac
											<Option value="Tac XR" <%If objRS("Med2")="Tac XR" Then Response.Write "Selected"%>>Tac XR
											</Select></td>
										
							<td align="center"  ><input type=text name="txtMed2Goal" size=9  maxlength=50 value="<%=objRS("Med2Goal")%>"></td>
						</tr>
						<tr>
							<td align="center"  ><input type=radio name=txtMaintPlanName value="Triple Therapy" <%If objRS("MaintPlanName")="Triple Therapy" Then Response.Write "CHECKED"%>  >Triple Therapy</td>
							<td align="center"  ><Select name="txtMed3">
											<Option value="" <%If objRS("Med3")="" Then Response.Write "Selected"%>>
											<Option value="AZA" <%If objRS("Med3")="AZA" Then Response.Write "Selected"%>>AZA
											<Option value="CSA (Modified)" <%If objRS("Med3")="CSA (Modified)" Then Response.Write "Selected"%>>CSA (Modified)
											<Option value="Everolimus" <%If objRS("Med3")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option value="Leflunomide" <%If objRS("Med3")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option value="MMF" <%If objRS("Med3")="MMF" Then Response.Write "Selected"%>>MMF
											<Option value="Myfortic" <%If objRS("Med3")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											<Option value="Pred" <%If objRS("Med3")="Pred" Then Response.Write "Selected"%>>Pred
											<Option value="Sirolimus" <%If objRS("Med3")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option value="Tac" <%If objRS("Med3")="Tac" Then Response.Write "Selected"%>>Tac
											<Option value="Tac XR" <%If objRS("Med3")="Tac XR" Then Response.Write "Selected"%>>Tac XR
											</Select></td>
										
							<td align="center"  ><input type=text name="txtMed3Goal" size=9  maxlength=50 value="<%=objRS("Med3Goal")%>"></td>
						</tr>
					
					</Table>	
					
					<br />New Plan to Start on<font color="Red">*</font>: <input type=text name=txtStartMaintPlan onBlur="validate_date(this,'Start Date')" value="<%=FormatDateTime(Now(),2)%>"  size=10  >
					<br /><br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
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
					 
					<hr />
					<br /><b>Rationale for change:</b><textarea rows=5 cols=75 name="txtMaintPlanRationale"><%=objRS("MaintPlanRationale") %></textarea> 
					<br >
        		 	<b>Prednisone taper plan:</b><textarea rows=5 cols=75 name="txtPredTaperPlan"><%=objRS("PredTaperPlan") %></textarea> 
        						               
					  <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						        <tr>
							        <td><%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save Changes" >
								        <Input Type="reset" Value="Reset" >
								        <%end if %></td>
        						
						        </tr>
					        </table>
					   </form>
					   
					  
					        
					 <hr />
					 
					 <form onsubmit="return formvalidation(this)" action="MaintenancePlan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					       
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
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antimetabolite'   order by StartDate Desc" , oConn, 1, 3%>
					
						<tr><td colspan="8"><font face="Arial Black">Antimetabolites</font></td>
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
						
							<td align="center"><input type=text name="txtNewAntimetDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewAntimetInd value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntimetMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewAntimetAR value=1></td>
							<td align="center"><input type=text name="txtNewAntimetComment" size=33 ></td>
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
						
						
					<%objRS1.Close
					Set objRS1 = Nothing%>
					
					<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='TCell Inhibitor'   order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="8"><font face="Arial Black">T-Cell Activation Inhibitors</font></td>
						</tr>
						
						<tr>
							<td><input type=text name=txtNewTCellStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewTCellStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewTCellImmuno>
											<Option value="">
											<Option value="Abatacept">Abatacept
											<Option value="Belatacept">Belatacept
											<Option value="CSA">CSA
											<Option value="Everolimus">Everolimus
											<Option value="CSA (Modified)">CSA (Modified)
											<Option value="Neoral">Neoral
											<Option value="Prograf">Prograf
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											<Option value="Tac XR">Tac XR
											</Select>
											</td>
							<td align="center"><Select name=txtNewTCellFrequency>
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
							<td align="center"><input type=text name="txtNewTCellDose" size=15 maxlength=50></td>
							<td align="center"><input type=checkbox name=chkNewTCellInd value=1></td>
							<td align="center"><input type=checkbox name=chkNewTCellMaint value=1></td>
							<td align="center"><input type=checkbox name=chkNewTCellAR value=1></td>
							<td align="center"><input type=text name="txtNewTCellComment" size=33 ></td>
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
					       
					       
					       
					       
					        <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						        <tr>
							        <td><%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save Only Immuno" >
								        <Input Type="reset" Value="Reset" >
								        <%end if %></form></td>
        						
						        </tr>
					        </table>
        
					               
        					         
					       
                    <%else%>
                    
                             
                                         
        					         
					        <hr color="#191995">
					        
					        <b>New Plan</b>
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
					    <tr>
					        <td width="20%" align="center"  ><input type=radio name=txtMaintPlanName value="None"  >None</td>
					        <td width="20%" align="center"  >Medication</td>
					        
					        <td width="20%" align="center"  >Goal level</td>
					    </tr>    
						<tr>
							<td align="center"  ><input type=radio name=txtMaintPlanName value="Monotherapy"  >Monotherapy</td>
							<td align="center"  ><Select name="txtMed1">
											<Option value="">
											<Option value="AZA">AZA
											<Option value="CSA (Modified)">CSA (Modified)
											<Option value="Everolimus">Everolimus
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											<Option value="Pred">Pred
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											<Option value="Tac XR">Tac XR
											</Select></td>
									
							<td align="center"  ><input type=text name="txtMed1Goal" size=9  maxlength=50></td>
						</tr>
					    <tr>
							<td align="center" ><input type=radio name=txtMaintPlanName value="Dual Therapy"  >Dual Therapy</td>
							<td align="center" ><Select name="txtMed2">
											<Option value="">
											<Option value="AZA">AZA
											<Option value="CSA (Modified)">CSA (Modified)
											<Option value="Everolimus">Everolimus
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											<Option value="Pred">Pred
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											<Option value="Tac XR">Tac XR
											</Select></td>
							
							<td align="center" ><input type=text name="txtMed2Goal" size=9  maxlength=50></td>
						</tr>
						<tr>
							<td align="center" ><input type=radio name=txtMaintPlanName value="Triple Therapy"  >Triple Therapy</td>
							<td align="center" ><Select name="txtMed3">
											<Option value="">
											<Option value="AZA">AZA
											<Option value="CSA (Modified)">CSA (Modified)
											<Option value="Everolimus">Everolimus
											<Option value="Leflunomide">Leflunomide
											<Option value="MMF">MMF
											<Option value="Myfortic">Myfortic
											<Option value="Pred">Pred
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											<Option value="Tac XR">Tac XR
											</Select></td>
							
							<td align="center" ><input type=text name="txtMed3Goal" size=9  maxlength=50></td>
						</tr>
					
					</Table>	
					
					<br />Start date/time<font color="Red">*</font>: <input type=text name=txtStartMaintPlan size=10 onBlur="validate_date(this,' Start Date')" value="<%=FormatDateTime(Now(),2)%>">
					<br /><br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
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
					 
					<hr />
					<br /><b>Rationale for plan:</b><textarea rows=5 cols=75 name="txtMaintPlanRationale"></textarea> 
					<br />
        		 	<b>Prednisone taper plan:</b><textarea rows=5 cols=75 name="txtPredTaperPlan"></textarea> 
        						               
					        <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						        <tr>
							        <td><%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save Changes" >
								        <Input Type="reset" Value="Reset" >
								        <%end if %></form></td>
        						
						        </tr>
					        </table>

				    <%End If
				
				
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


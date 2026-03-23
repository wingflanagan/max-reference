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
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim nextRecord
					nextRecord = 0
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim result
					Dim adParamInput
					Dim maxnum
					Dim apptDt
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind
					Dim conn_mindh
				    Dim sql
				    Dim monthsback
				    Dim objRSMed
				    Dim maxlabsdate
				    Dim nextmaxlabsdate
				    Dim nextnextmaxlabsdate
				    Dim MRN
				    Dim newmonths
				    Dim oldmonths
				    Dim MindRS
				    Dim MindRS1
					maxnum = ""
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.Execute("SET lockmode session where readlock = nolock")
					
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					conn_mindh.Execute("SET lockmode session where readlock = nolock")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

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
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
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
			
			If Request.Form("btnSubmit") = "UpdateLabs" Then
			
		
			
			        'Find the last Labs date

					set objRS = Server.CreateObject("ADODB.Recordset")
					
                	maxlabsdate=""
                    MRN = "U" & Replace(objRS2("HospitalNum"),"-","")


					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS2("PatientID")&"  and LabNum in (19,20,27,2,15,41,112,111,39,38) " , oConn, 1, 3
					sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		            " WHERE i1.id = '" & MRN & "'" & _
		            " AND i1.ent_id = i2.ent_id" & _
		            " AND i2.id = l.pat_no" & _
		            " AND l.test_mcode IN ('AFPNOT','PROPAT','PROINR','FK506','CSPR','CSA','HEAG','HEAB','NA','WBC','ALB')"
		            Set mindRS = conn_mind.Execute(sql)
		            maxcollectdate = mindRS("maxDt")
		            Set mindRS1 = conn_mindh.Execute(sql)
		            maxcollectdate1 = mindRS1("maxDt")
					


					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		            maxlabsdate = maxcollectdate
		            ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		            maxlabsdate = maxcollectdate1
		            Else
		            maxlabsdate = objRS("maxlabdate")
		            End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing

                  
                    
                    If CDate(maxlabsdate)<>"1/1/1900"  Then
                    
                        'insert lastLabs date in max_adm.HepTreatScreen if not already entered
                    
                        Set objRS4 = Server.CreateObject("ADODB.Recordset")
				        objRS4.Open "Select * from max_adm.HepTreatScreen where HepID="&CStr(Request.Form("txtHepID"))&" and VisitType='Labs' and ActualDate ='"&maxlabsdate&"'  " , oConn, 1, 3

                        if objRS4.EOF then
                        
                                strInsert = "INSERT INTO max_adm.HepTreatScreen (HepID, VisitType"
						        strValues = "Values ("&CStr(Request.Form("txtHepID"))&", 'Labs' "
                                
                                strInsert = strInsert & ", ActualDate"
					            strValues = strValues &", '"&maxlabsdate&"' "
					            
					                                                                         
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
                        
                        objRS4.Close
					    Set objRS4 = Nothing
					    
					    
					    'find previous labs date
					    set objRS = Server.CreateObject("ADODB.Recordset")
					    nextmaxlabsdate=""
                    

					        objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS2("PatientID")&" and LabDate < '"&maxlabsdate&"'  and LabNum in (19,20,27,2,15,41,112,111,39,38) " , oConn, 1, 3
					        sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		                    " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                    " WHERE i1.id = '" & MRN & "'" & _
		                    " AND i1.ent_id = i2.ent_id" & _
		                    " AND i2.id = l.pat_no" & _
		                    " AND l.collect_dttm < '"&maxlabsdate&"'" & _
		                    " AND l.test_mcode IN ('AFPNOT','PROPAT','PROINR','FK506','CSPR','CSA','HEAG','HEAB','NA','WBC','ALB')"
		                    Set mindRS = conn_mind.Execute(sql)
		                    maxcollectdate = mindRS("maxDt")
		                    Set mindRS1 = conn_mindh.Execute(sql)
		                    maxcollectdate1 = mindRS1("maxDt")
        					


					        If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		                    nextmaxlabsdate = maxcollectdate
		                    ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		                    nextmaxlabsdate = maxcollectdate1
		                    Else
		                    nextmaxlabsdate = objRS("maxlabdate")
		                    End If


					        objRS.Close
					        Set objRS = Nothing
					        MindRS.Close
					        Set MindRS = Nothing
					        MindRS1.Close
					        Set MindRS1 = Nothing
					        
					         If CDate(nextmaxlabsdate)<>"1/1/1900"  Then
                    
                                        'insert lastLabs date in max_adm.HepTreatScreen if not already entered
                                    
                                        Set objRS4 = Server.CreateObject("ADODB.Recordset")
				                        objRS4.Open "Select * from max_adm.HepTreatScreen where HepID="&CStr(Request.Form("txtHepID"))&" and VisitType='Labs' and ActualDate ='"&nextmaxlabsdate&"'  " , oConn, 1, 3

                                        if objRS4.EOF then
                                        
                                                strInsert = "INSERT INTO max_adm.HepTreatScreen (HepID, VisitType"
						                        strValues = "Values ("&CStr(Request.Form("txtHepID"))&", 'Labs' "
                                                
                                                strInsert = strInsert & ", ActualDate"
					                            strValues = strValues &", '"&nextmaxlabsdate&"' "
                					            
                					                                                                         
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
                                        
                                        objRS4.Close
					                    Set objRS4 = Nothing
					                    
					                    
					                    'find previous labs date
					                            set objRS = Server.CreateObject("ADODB.Recordset")
					                            nextnextmaxlabsdate=""
                                            

					                                objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS2("PatientID")&" and LabDate < '"&nextmaxlabsdate&"'  and LabNum in (19,20,27,2,15,41,112,111,39,38) " , oConn, 1, 3
					                                sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		                                            " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                                            " WHERE i1.id = '" & MRN & "'" & _
		                                            " AND i1.ent_id = i2.ent_id" & _
		                                            " AND i2.id = l.pat_no" & _
		                                            " AND l.collect_dttm < '"&nextmaxlabsdate&"'" & _
		                                            " AND l.test_mcode IN ('AFPNOT','PROPAT','PROINR','FK506','CSPR','CSA','HEAG','HEAB','NA','WBC','ALB')"
		                                            Set mindRS = conn_mind.Execute(sql)
		                                            maxcollectdate = mindRS("maxDt")
		                                            Set mindRS1 = conn_mindh.Execute(sql)
		                                            maxcollectdate1 = mindRS1("maxDt")
                                					


					                                If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		                                            nextnextmaxlabsdate = maxcollectdate
		                                            ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		                                            nextnextmaxlabsdate = maxcollectdate1
		                                            Else
		                                            nextnextmaxlabsdate = objRS("maxlabdate")
		                                            End If


					                                objRS.Close
					                                Set objRS = Nothing
					                                MindRS.Close
					                                Set MindRS = Nothing
					                                MindRS1.Close
					                                Set MindRS1 = Nothing
                        					        
					                                 If CDate(nextnextmaxlabsdate)<>"1/1/1900"  Then
                        					         
                        					                 'insert lastLabs date in max_adm.HepTreatScreen if not already entered
                                    
                                                                Set objRS4 = Server.CreateObject("ADODB.Recordset")
				                                                objRS4.Open "Select * from max_adm.HepTreatScreen where HepID="&CStr(Request.Form("txtHepID"))&" and VisitType='Labs' and ActualDate ='"&nextnextmaxlabsdate&"'  " , oConn, 1, 3

                                                                if objRS4.EOF then
                                                                
                                                                        strInsert = "INSERT INTO max_adm.HepTreatScreen (HepID, VisitType"
						                                                strValues = "Values ("&CStr(Request.Form("txtHepID"))&", 'Labs' "
                                                                        
                                                                        strInsert = strInsert & ", ActualDate"
					                                                    strValues = strValues &", '"&nextnextmaxlabsdate&"' "
                                        					            
                                        					                                                                         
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
                                                                
                                                                objRS4.Close
					                                            Set objRS4 = Nothing
					                                 End If
					                    
					                    
					    End IF

                    
                    End If
			
			End IF
			
						
			
			If Request.Form("btnSubmit") = "Save" Then
			
			        
					If Len(Request.Form("txtInitialDate"))>0 then
					    

					    'Start building the SQL string
					    strInsert = "Insert into max_adm.HepTreatmt (PatientID, InitialDate, ProviderID, TreatmtStatus, Comments"
					    strValues = "Values ('" &CStr(Request.QueryString("ID")) & "', '" &CStr(Request.Form("txtInitialDate")) & "', '" &CStr(Request.Form("txtProviderID")) & "' , '" &CStr(Request.Form("txtTreatmtStatus")) & "' , '" &Cstr(newstr(Request.Form("txtComments"))) & "'   "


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
					
				   
					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update max_adm.HepTreatmt table
					strSQL = "UPDATE max_adm.HepTreatmt SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TreatmtType = '"& Cstr(Request.Form("txtTreatmtType")) & "'"
					strSQL = strSQL & ", TreatmtStatus = '"& Cstr(Request.Form("txtTreatmtStatus")) & "'"
					strSQL = strSQL & ", ProviderID = '"& Cstr(Request.Form("txtProviderID")) & "'"
					strSQL = strSQL & ", NCID = '"& Cstr(Request.Form("txtNCID")) & "'"
					strSQL = strSQL & ", Genotype = '"& Cstr(Request.Form("txtGenotype")) & "'"
					strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					strSQL = strSQL & ", Compliance = '"& Cstr(newstr(Request.Form("txtCompliance"))) & "'"
					strSQL = strSQL & ", MedAssistance = '"& Cstr(newstr(Request.Form("txtMedAssistance"))) & "'"
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", kgWeight = Null"
						strSQL = strSQL & ", BMI = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
						If Len(Request.Form("txtCmHeight"))=0 Then
						strSQL = strSQL & ", cmHeight = Null"
						strSQL = strSQL & ", BMI = Null"
						Else
						    strSQL = strSQL & ", cmHeight = "& CDbl(Request.Form("txtcmHeight"))
							strSQL = strSQL & ", BMI = " &CDbl(Request.Form("txtKgWeight")/Request.Form("txtCmHeight")/Request.Form("txtCmHeight")*10000)
						End If
					End If
				    
				    strSQL = strSQL & ", Fibrosis = '"& Cstr(newstr(Request.Form("txtFibrosis"))) & "'"
					strSQL = strSQL & ", Cirrhosis = '"& Cstr(newstr(Request.Form("txtCirrhosis"))) & "'"
					
					If  Len(Request.Form("txtMELDScore"))=0 Then
					strSQL = strSQL & ", MELDScore = Null"
					Else
					strSQL = strSQL & ", MELDScore =  "& CLng(Request.Form("txtMELDScore"))
					end If
					strSQL = strSQL & ", ReasonTerminated = '"& Cstr(newstr(Request.Form("txtReasonTerminated"))) & "'"
					strSQL = strSQL & ", ReasonTerminatedComment = '"& Cstr(newstr(Request.Form("txtReasonTerminatedComment"))) & "'"
					
					
					If Len(Request.Form("txtTerminatedDate"))=0 Then
						strSQL = strSQL & ", TerminatedDate = Null"
					Else
					strSQL = strSQL & ", TerminatedDate = '"& Cstr(Request.Form("txtTerminatedDate")) & "'"
					End If
					
					
					'Set the Where clause
					strSQL = strSQL & " Where (HepID =" &Request.Form("txtHepID")&") "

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
				    objRS1.Open "Select * from max_adm.HepTreatScreen where (HepID =" & Request.Form("txtHepID")&")", oConn, 1, 3

				    Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.HepTreatScreen SET "

					'Add the value to the SQL string
					strSQL = strSQL & "HepID = "& Cstr(Request.Form("txtHepID")) & ""
					
					If Len(Request.Form("txtDueDate"&objRS1("ScreenID")))=0 Then
						strSQL = strSQL & ", DueDate = Null"
					Else
					strSQL = strSQL & ", DueDate = '"& Cstr(Request.Form("txtDueDate"&objRS1("ScreenID"))) & "'"
					End If
					
					If Len(Request.Form("txtActualDate"&objRS1("ScreenID")))=0 Then
						strSQL = strSQL & ", ActualDate = Null"
					Else
					strSQL = strSQL & ", ActualDate = '"& CDate(Request.Form("txtActualDate"&objRS1("ScreenID"))) & "'"
					End If
					
					strSQL = strSQL & ", Comment = '"& Cstr(newstr(Request.Form("txtComment"&objRS1("ScreenID"))))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (ScreenID =" & objRS1("ScreenID")&") "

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
					
					
					If Len(Request.Form("txtVisitDueDateNew"))>0 or Len(Request.Form("txtVisitActualDateNew"))>0 then
					        'Start building the SQL string
							strInsert = "Insert into max_adm.HepTreatScreen (HepID"
							strValues = "Values (" &CStr(Request.Form("txtHepID")) & " "

							If Len(Request.Form("txtVisitDueDateNew"))>0 then
							strInsert = strInsert & ", DueDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtVisitDueDateNew"))&"' "
                            End If
                            
                            If Len(Request.Form("txtVisitActualDateNew"))>0 then
							strInsert = strInsert & ", ActualDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtVisitActualDateNew"))&"' "
                            End If
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", 'Clinic' "
						 
							strInsert = strInsert & ", Comment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtVisitCommentNew")))&"' "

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
					
					If Len(Request.Form("txtParaDueDateNew"))>0 or Len(Request.Form("txtParaActualDateNew"))>0 then
					        'Start building the SQL string
							strInsert = "Insert into max_adm.HepTreatScreen (HepID"
							strValues = "Values (" &CStr(Request.Form("txtHepID")) & " "

							If Len(Request.Form("txtParaDueDateNew"))>0 then
							strInsert = strInsert & ", DueDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtParaDueDateNew"))&"' "
                            End If
                            
                            If Len(Request.Form("txtParaActualDateNew"))>0 then
							strInsert = strInsert & ", ActualDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtParaActualDateNew"))&"' "
                            End If
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", 'Paracentesis' "
						 
							strInsert = strInsert & ", Comment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtParaCommentNew")))&"' "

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
					
					If Len(Request.Form("txtLabDueDateNew"))>0 or Len(Request.Form("txtLabActualDateNew"))>0 then
					        'Start building the SQL string
							strInsert = "Insert into max_adm.HepTreatScreen (HepID"
							strValues = "Values (" &CStr(Request.Form("txtHepID")) & " "

							If Len(Request.Form("txtLabDueDateNew"))>0 then
							strInsert = strInsert & ", DueDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtLabDueDateNew"))&"' "
                            End If
                            
                            If Len(Request.Form("txtLabActualDateNew"))>0 then
							strInsert = strInsert & ", ActualDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtLabActualDateNew"))&"' "
                            End If
							
							strInsert = strInsert & ", VisitType"
							strValues = strValues &", 'Labs' "
						 
							strInsert = strInsert & ", Comment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtLabCommentNew")))&"' "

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
					
					
				
				
		'Save Immunosup changes	
				
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Immunosup where (PatientID =" & Request.QueryString("ID")&") and (StopDate > DateAdd(day,-(30*"&Request.Form("txtMonths")&"),'"&date()&"') or StopDate Is Null)" , oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Immunosup SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
				
				If Len(Request.Form("txtStartDateIm"&objRS1("ImmunoID")))>0 then
				        If IsNull(objRS1("StartedBy")) and IsNull(objRS1("StartDate")) then
				        strSQL = strSQL & ", StartedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				strSQL = strSQL & ", StartDate = '"& Cstr(Request.Form("txtStartDateIm"&objRS1("ImmunoID"))) & "'"
				Else
				strSQL = strSQL & ", StartDate = '9/9/9999'"
				End If
				
				
				
				If Len(Request.Form("txtStopDateIm"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDateIm"&objRS1("ImmunoID"))) & "'"
				        If IsNull(objRS1("StoppedBy")) and  IsNull(objRS1("StopDate")) then
				        strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				Else
				strSQL = strSQL & ", StopDate = Null "        
				End If
				strSQL = strSQL & ", Dose = '"& Cstr(Request.Form("txtDoseIm"&objRS1("ImmunoID"))) & "'"
				strSQL = strSQL & ", Frequency = '"& Cstr(Request.Form("txtFrequencyIm"&objRS1("ImmunoID"))) & "'"
				
				
				strSQL = strSQL & ", Immuno = '"& Cstr(Request.Form("txtImmuno"&objRS1("ImmunoID"))) & "'"
				
				If Len(Request.Form("txtCommentIm"&objRS1("ImmunoID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtCommentIm"&objRS1("ImmunoID")))&"'"
				        If IsNull(objRS1("CommentedBy"))  and (IsNull(objRS1("Comment")) or Len(objRS1("Comment"))=0) then
				        strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				Else
				strSQL = strSQL & ", Comment = ''"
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

					

					If Len(Request.Form("txtNewSteroidFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewSteroidFrequency"))&"' "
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

					
					If Len(Request.Form("txtNewTCellFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewTCellFrequency"))&"' "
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

					
					If Len(Request.Form("txtNewAntimetFrequency"))>0 Then
					strInsert = strInsert & ", Frequency"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntimetFrequency"))&"' "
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
					
						
		'Save medication changes
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Medication where (PatientID =" & Request.QueryString("ID")&") and (StopDate > DateAdd(day,-(30*"&Request.Form("txtMonths")&"),'"&date()&"') or StopDate Is Null)" , oConn, 1, 3

				Do While not objRS1.EOF
				'Start building the SQL string to update insurance table
				strSQL = "UPDATE Medication SET "

				'Add the value to the SQL string
				strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
				
				If Len(Request.Form("txtStartDate"&objRS1("MedID")))>0 then
				        If IsNull(objRS1("StartedBy")) and IsNull(objRS1("StartDate")) then
				        strSQL = strSQL & ", StartedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				strSQL = strSQL & ", StartDate = '"& Cstr(Request.Form("txtStartDate"&objRS1("MedID"))) & "'"
				Else
				strSQL = strSQL & ", StartDate = '9/9/9999'"
				End If
				
				
				
				If Len(Request.Form("txtStopDate"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", StopDate = '"& Cstr(Request.Form("txtStopDate"&objRS1("MedID"))) & "'"
				        If IsNull(objRS1("StoppedBy")) and  IsNull(objRS1("StopDate")) then
				        strSQL = strSQL & ", StoppedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				Else
				strSQL = strSQL & ", StopDate = Null "        
				End If
				strSQL = strSQL & ", Dose = '"& Cstr(Request.Form("txtDose"&objRS1("MedID"))) & "'"
				
				strSQL = strSQL & ", Route = '"& Cstr(Request.Form("txtRoute"&objRS1("MedID"))) & "'"
				
				strSQL = strSQL & ", Medication = '"& Cstr(Request.Form("txtMedication"&objRS1("MedID"))) & "'"
				
				If Len(Request.Form("txtComment"&objRS1("MedID")))>0 then
				strSQL = strSQL & ", Comment = '"& Cstr(Request.Form("txtComment"&objRS1("MedID")))&"'"
				        If IsNull(objRS1("CommentedBy"))  and (IsNull(objRS1("Comment")) or Len(objRS1("Comment"))=0) then
				        strSQL = strSQL & ", CommentedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				        End If
				Else
				strSQL = strSQL & ", Comment = ''"
				End If

				'Set the Where clause
				strSQL = strSQL & " Where (MedID =" & objRS1("MedID")&") "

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
				
				If Len(Request.Form("txtNewBetaMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Beta Blocker','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewBetaStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewBetaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaMedication"))&"' "

					If Len(Request.Form("txtNewBetaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaDose"))&"' "
					End If

					If Len(Request.Form("txtNewBetaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewBetaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewBetaComment"))&"' "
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
				
				If Len(Request.Form("txtNewAntivMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Antiviral','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewAntivStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewAntivStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivMedication"))&"' "

					If Len(Request.Form("txtNewAntivDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivDose"))&"' "
					End If

					If Len(Request.Form("txtNewAntivRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivRoute"))&"' "
					End If

					If Len(Request.Form("txtNewAntivComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewAntivComment"))&"' "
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
				
				If Len(Request.Form("txtNewEncephaMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Hepatic Encephal','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewEncephaStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewEncephaStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaMedication"))&"' "

					If Len(Request.Form("txtNewEncephaDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaDose"))&"' "
					End If

					If Len(Request.Form("txtNewEncephaRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaRoute"))&"' "
					End If

					If Len(Request.Form("txtNewEncephaComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewEncephaComment"))&"' "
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
				
				If Len(Request.Form("txtNewDiureticMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Diuretic','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewDiureticStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewDiureticStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticMedication"))&"' "

					If Len(Request.Form("txtNewDiureticDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticDose"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticRoute"))&"' "
					End If

					If Len(Request.Form("txtNewDiureticComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewDiureticComment"))&"' "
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
				
				If Len(Request.Form("txtNewOtherMedication"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Medication (PatientID,Category , Creator, Updator"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & ", 'Other','" &Session("user_id")& "','" &Session("user_id")& "' "

					If Len(Request.Form("txtNewOtherStartDate"))>0 Then
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStartDate"))&"' "
					strInsert = strInsert & ", StartedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					Else
					strInsert = strInsert & ", StartDate"
					strValues = strValues &", '9/9/9999' "
					ENd If
					
					If Len(Request.Form("txtNewOtherStopDate"))>0 Then
					strInsert = strInsert & ", StopDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherStopDate"))&"' "
					strInsert = strInsert & ", StoppedBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					strInsert = strInsert & ", Medication"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherMedication"))&"' "

					If Len(Request.Form("txtNewOtherDose"))>0 Then
					strInsert = strInsert & ", Dose"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherDose"))&"' "
					End If

					If Len(Request.Form("txtNewOtherRoute"))>0 Then
					strInsert = strInsert & ", Route"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherRoute"))&"' "
					End If

					If Len(Request.Form("txtNewOtherComment"))>0 Then
					strInsert = strInsert & ", Comment"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewOtherComment"))&"' "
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
	End If		
                    
                    if  Len(Request.Form("txtHepID"))>0 then
                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHepTreatmtList Where (PatientID =" & Request.QueryString("ID")&") and HepID =" &Request.Form("txtHepID")&"  order by InitialDate desc", oConn, 1, 3
					Else
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHepTreatmtList Where (PatientID =" & Request.QueryString("ID")&")  order by InitialDate desc", oConn, 1, 3
					End If
					
					If objRS.EOF then%>
					
					<font face="Arial Black">History of Hepatology Plan of Care</font>
					<form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									            
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Start Date<font color="Red">*</font></td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Attending</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</td>
							</tr>
							<tr>
							     <td align="center"><input type=text name="txtInitialDate" onBlur="validate_date(this,'Initial Date')" maxlength=10 size=10 ></td>
							    <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Name, EmployeeID from Attendings where HepAdvocate = 1 and Inactive = 0 ORDER BY Name", Oconn, 1, 3
								%>
							<td width="22%"><select name="txtProviderID">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" >
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td>
							     
							     <td> <Select name="txtTreatmtStatus" ID="Select1">
									    <Option >
									    <Option >Acute Follow-up
									    <Option >Long Term Follow-up
									    <Option >Maintenance
									    <Option >Discontinued from Case Management
							            	</Select></td>
							     <td><textarea rows=3 cols=25 name=txtComments></textarea> </td>
							</tr>		
						</Table>
									
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								
								</form></td>
						</tr>
					</table>
				
									
					
					
					<%Else
						 %>     <font face="Arial Black">Hepatology Plan of Care Information</font>
                                <form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									                <input type="hidden" name="Action" value="Update">
									Start of Treatment Date: <%= objRS("InitialDate")%>
									<Table border=0 cellpadding="0" cellspacing="0" width="100%">
									   <tr>             
									      <td bgcolor="#dbdbdb" width="10%"> Nurse:  </td>
									       <td width="30%"><Select name=txtNCID >
									                <Option <% If objRS("NCID")="" Then Response.Write "Selected"%>>
									                <Option value = "245" <% If objRS("NCID")="245" Then Response.Write "Selected"%>>Diane
									               <Option value = "484" <% If objRS("NCID")="484" Then Response.Write "Selected"%>>Suzie
								                </Select>  </td>  
								            
									      <td bgcolor="#dbdbdb" width="10%"> Provider:  </td>
									      
								                
									         <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							            objRS3.Open "Select Name, EmployeeID from Attendings where HepAdvocate = 1 and Inactive = 0 ORDER BY Name", Oconn, 1, 3
								%>
							<td align="left" >    
							<select name="txtProviderID">
							<option></option>
							<%
							'Loop through the recordset adding each surgeons to the combo box
							Do While Not objRS3.EOF%>
							<option value="<%=objRS3("EmployeeID")%>" <% If objRS("ProviderID")=objRS3("EmployeeID") Then Response.Write "Selected"%>>
							<%=objRS3("Name")%></option>
							<%
							objRS3.MoveNext
							Loop

							'Close and dereference database objects
							objRS3.Close
							Set objRS3 = Nothing

							%>
							</select></td> 
                                    </tr> 
                                     <tr></tr>  
                                         <tr>
                                         <td bgcolor="#dbdbdb">Diagnosis:</td>
                                         <td>
                                         <Select name="txtTreatmtType" ID="Select9">
									    <Option <% If objRS("TreatmtType")="" Then Response.Write "Selected"%>>
									    <Option <% If objRS("TreatmtType")="AIH" Then Response.Write "Selected"%>>AIH
									    <Option <% If objRS("TreatmtType")="AIH/PBC" Then Response.Write "Selected"%>>AIH/PBC
									    <Option <% If objRS("TreatmtType")="ESLD" Then Response.Write "Selected"%>>ESLD
									    <Option <% If objRS("TreatmtType")="Hemochromatosis" Then Response.Write "Selected"%>>Hemochromatosis
									    <Option <% If objRS("TreatmtType")="Hepatitis B" Then Response.Write "Selected"%>>Hepatitis B
									    <Option <% If objRS("TreatmtType")="Hepatitis C" Then Response.Write "Selected"%>>Hepatitis C
									    <Option <% If objRS("TreatmtType")="PBC" Then Response.Write "Selected"%>>PBC
							            <Option <% If objRS("TreatmtType")="PSC" Then Response.Write "Selected"%>>PSC
									    <Option <% If objRS("TreatmtType")="Wilson's disease" Then Response.Write "Selected"%>>Wilson's disease
							            	</Select>
								        </td>
                                         <td bgcolor="#dbdbdb">Status:</td>
                                         <td> 
                                         <Select name="txtTreatmtStatus" ID="Select10">
									    <Option <% If objRS("TreatmtStatus")="" Then Response.Write "Selected"%>>
									    <Option <% If objRS("TreatmtStatus")="Acute Follow-up" Then Response.Write "Selected"%>>Acute Follow-up
									    <Option <% If objRS("TreatmtStatus")="Long Term Follow-up" Then Response.Write "Selected"%>>Long Term Follow-up
									    <Option <% If objRS("TreatmtStatus")="Maintenance" Then Response.Write "Selected"%>>Maintenance
									    <Option <% If objRS("TreatmtStatus")="Discontinued from Case Management" Then Response.Write "Selected"%>>Discontinued from Case Management
							            	</Select></td>
                                         <td></td>
                                         </tr> 
                                     </table>
                                     <b>Comment:</b><textarea rows=3 cols=75 name=txtComments><%=objRS("Comments")%></textarea>  
                                      <b>Compliance Issue:</b><textarea rows=3 cols=75 name=txtCompliance><%=objRS("Compliance")%></textarea>    									       
								<hr color="#191995">
								        <font face="Arial Black">Medical Information</font><br /><br />
						                <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						                
						                <tr>
							                <td width="15%" bgcolor="#dbdbdb">Age:</td>
							                <td width="20%"><%=Left((datediff("d",objRS("DOB"),date())/365.25),2)%></td>
							                <td width="15%" bgcolor="#dbdbdb">Gender:</td>
							                <td width="15%"><%=objRS("Gender")%></td>
							                <td width="15%" ></td>
							                <td width="20%"></td>
						                </tr>
						                <tr></tr>
						                <tr>
						                    <td bgcolor="#dbdbdb">Weight:</td>
							                <td ><input type=text name="txtkgWeight" maxlength=50 size=7 value="<%=objRS("kgWeight")%>" ID="Text2">Kg</td>
							                <td bgcolor="#dbdbdb">Height:</td>
							                <td ><input type=text name="txtcmHeight" maxlength=50 size=7 value="<%=objRS("cmHeight")%>" ID="Text1">cm</td>
							                <td bgcolor="#dbdbdb">BMI:</td>
							                <td><%If objRS("BMI")>0 Then 								    
								                    Response.Write Round(objRS("BMI"),1)
							                	End If%></td>
                						</tr>
					                	<tr></tr>
						                <tr>
						                     <td bgcolor="#dbdbdb">Genotype:</td>
							                <td><Select name="txtGenotype" >
									                <Option <% If objRS("Genotype")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Genotype")="1" Then Response.Write "Selected"%>>1
									                <Option <% If objRS("Genotype")="1a" Then Response.Write "Selected"%>>1a
									                <Option <% If objRS("Genotype")="1b" Then Response.Write "Selected"%>>1b
									                <Option <% If objRS("Genotype")="2" Then Response.Write "Selected"%>>2
									                <Option <% If objRS("Genotype")="3" Then Response.Write "Selected"%>>3
									                <Option <% If objRS("Genotype")="4" Then Response.Write "Selected"%>>4
									                <Option <% If objRS("Genotype")="5" Then Response.Write "Selected"%>>5
									                <Option <% If objRS("Genotype")="6" Then Response.Write "Selected"%>>6
								                    <Option <% If objRS("Genotype")="NA" Then Response.Write "Selected"%>>NA
									                 </Select></td>
						                   
						                    <td bgcolor="#dbdbdb">Fibrosis:</td>
						                    <td><Select name="txtFibrosis" >
									                <Option <% If objRS("Fibrosis")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Fibrosis")="Stage 1" Then Response.Write "Selected"%>>Stage 1
									                <Option <% If objRS("Fibrosis")="Stage 2" Then Response.Write "Selected"%>>Stage 2
									                <Option <% If objRS("Fibrosis")="Stage 3" Then Response.Write "Selected"%>>Stage 3
									                <Option <% If objRS("Fibrosis")="Stage 4" Then Response.Write "Selected"%>>Stage 4
									                <Option <% If objRS("Fibrosis")="Unknown" Then Response.Write "Selected"%>>Unknown
								                </Select></td>   
								                <td bgcolor="#dbdbdb">Cirrhosis:</td>
						                    <td><Select name="txtCirrhosis" >
									                <Option <% If objRS("Cirrhosis")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Cirrhosis")="Compensated" Then Response.Write "Selected"%>>Compensated
									                <Option <% If objRS("Cirrhosis")="Decompensated" Then Response.Write "Selected"%>>Decompensated
									                <Option <% If objRS("Cirrhosis")="Recompensated" Then Response.Write "Selected"%>>Recompensated
								                </Select></td>   
						                </tr>
						                <tr></tr>
						                <tr>
						                    
						                    <td bgcolor="#dbdbdb">MELD:</td>
						                    <td ><input type=text name="txtMELDScore"  size=10 value="<%=objRS("MELDScore")%>" ID="Text3"></td>
						                      
						                </tr>
						       			</table>
						<hr color="#191995">
						 <font face="Arial Black">Clinic Visit Management</font><br />
						             
						    <%
						    ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('032')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing
						    
						    Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    strSQL1 = "Select * from max_adm.HepTreatScreen Where VisitType ='Clinic' and HepID =" &objRS("HepID") &"  order by DueDate desc, ActualDate desc   "
						    objRS1.Open strSQL1, oConn,1 , 3 %>
						    <i>Next Clinic Scheduled : </i><font size="-2" color="green"><%=apptDt%></font>
						    <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						             <tr><td  bgcolor="#dbdbdb" align="center">Next Due Date</td>
						                <td  bgcolor="#dbdbdb" align="center">Actual Visit Date</td>
						                <td bgcolor="#dbdbdb" align="center">Comment</td>
						             </tr>
						              <tr>
						             
						                <TD align="center"><input type=text name="txtVisitDueDateNew" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 >&nbsp;</TD>
						                <TD align="center"><input type=text name="txtVisitActualDateNew" onBlur="validate_date(this,'Visit Date')"  maxlength=10  size=9 >&nbsp;</TD>
						                <TD align="center"><input type=text name="txtVisitCommentNew" maxlength=1000  size=60 >&nbsp;</TD>
						             </tr>
						             <%
						             Do While not objRS1.EOF%>
						             <tr>
						             
						                <TD align="center"><input type=text name="txtDueDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 value="<%=objRS1("DueDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtActualDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Visit Date')"  maxlength=10  size=9 value="<%=objRS1("ActualDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtComment<%=objRS1("ScreenID")%>" maxlength=1000  size=60 value="<%=objRS1("Comment")%>">&nbsp;</TD>
						             </tr>
						             <%
						             objRS1.MoveNext
							            Loop
							            %>
							            
							          
						    </Table>
						    
						    <%	objRS1.Close
					        Set objRS1 = Nothing %>
						 
						 <hr color="#191995">
						  <font face="Arial Black">Paracentesis Management</font><br />
						             
						    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    strSQL1 = "Select * from max_adm.HepTreatScreen Where VisitType ='Paracentesis' and HepID =" &objRS("HepID") &"  order by DueDate desc, ActualDate desc   "
						    objRS1.Open strSQL1, oConn,1 , 3 %>
						    
						    <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						             <tr><td  bgcolor="#dbdbdb" align="center">Next Due Date</td>
						                <td  bgcolor="#dbdbdb" align="center">Actual Test Date</td>
						                <td bgcolor="#dbdbdb" align="center">Comment</td>
						             </tr>
						              <tr>
						             
						                <TD align="center"><input type=text name="txtParaDueDateNew" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 >&nbsp;</TD>
						                <TD align="center"><input type=text name="txtParaActualDateNew" onBlur="validate_date(this,'Visit Date')"  maxlength=10  size=9 >&nbsp;</TD>
						                <TD align="center"><input type=text name="txtParaCommentNew" maxlength=1000  size=60 >&nbsp;</TD>
						             </tr>
						             <%
						             Do While not objRS1.EOF%>
						             <tr>
						             
						                <TD align="center"><input type=text name="txtDueDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 value="<%=objRS1("DueDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtActualDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Visit Date')"  maxlength=10  size=9 value="<%=objRS1("ActualDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtComment<%=objRS1("ScreenID")%>" maxlength=1000  size=60 value="<%=objRS1("Comment")%>">&nbsp;</TD>
						             </tr>
						             <%
						             objRS1.MoveNext
							            Loop
							            %>
							            
							          
						    </Table>
						    
						    <%	objRS1.Close
					        Set objRS1 = Nothing %>
						 
						 <hr color="#191995">
						  <font face="Arial Black">Labs Management</font><br />
						        <input type=submit name="btnSubmit" value="UpdateLabs">
						         <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    strSQL1 = "Select * from max_adm.HepTreatScreen Where VisitType ='Labs' and HepID =" &objRS("HepID") &"  order by DueDate desc, ActualDate desc   "
						    objRS1.Open strSQL1, oConn,1 , 3 %>
						    
						    <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						             <tr><td  bgcolor="#dbdbdb" align="center">Next Due Date</td>
						                <td  bgcolor="#dbdbdb" align="center">Actual Test Date</td>
						                <td bgcolor="#dbdbdb" align="center">HBeAg/HBeAb/Tac/CSA/AFP/BMP/HFP/CBC/PT/INR</td>
						                <td bgcolor="#dbdbdb" align="center">Comment</td>
						             </tr>
						              <tr>
						             
						                <TD align="center"><input type=text name="txtLabDueDateNew" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 >&nbsp;</TD>
						                <TD align="center">&nbsp;</TD>
						                <TD align="center">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtLabCommentNew" maxlength=1000  size=30 >&nbsp;</TD>
						             </tr>
						             <%
						             Do While not objRS1.EOF
						             result = ""
						             If Len(objRS1("ActualDate"))>0 then
						                      'get labs from Mind and external
        						              
						                      set objRS5 = Server.CreateObject("ADODB.Recordset")
				                              objRS5.Open "Select * From LabValues Inner Join Laboratory on LabValues.LabNum = Laboratory.LabNum Where PatientID="&Request.QueryString("ID")&" and LabDate = '" & objRS1("ActualDate")& "' and LabValues.LabNum in (19,20,27,2,15,41,112,111,39,38) " , oConn, 1, 3
				                                Do While not objRS5.EOF 
                            			       
			                                        result = result&objRS5("test_mcode")&":"&objRS5("LabValue")&"; "
                            			       
			                                         objRS5.MoveNext
							                         Loop
			                                    objRS5.Close
					                            Set objRS5 = Nothing
                            					
					                          if len(result)=0 then
        						              
						                                MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
                			        
			                                                 sql = "SELECT DISTINCT code=trim(m.mcode),test_units, b.collect_dttm,result=ifnull(r.result,-1),result_txt=trim(ifnull(t.lab_result_txt,''))" & _
            		                                        " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		                                        " LEFT JOIN lab_result_txt t" & _
            		                                        " ON r.pat_no = t.pat_no" & _
            		                                        " AND r.lab_result_seq = t.lab_result_seq" & _
            		                                        " AND t.lab_result_txt_order = 0" & _
            		                                        " AND t.note_no = 0" & _
            		                                        " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		                                        " mcode m" & _
            		                                        " WHERE i1.id = '" & MRN & "'" & _
            		                                        " AND i1.ent_id = i2.ent_id" & _
            		                                        " AND i2.id = b.pat_no " & _
            		                                        " AND b.collect_dttm = '" & objRS1("ActualDate") & "'" & _
            		                                        " AND b.pat_no = r.pat_no" & _
            		                                        " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		                                        " AND m.mcode IN ('AFPNOT','PROPAT','PROINR','FK506','CSPR','CSA','HEAG','HEAB','NA','WBC','ALB')"& _
            		                                        " AND r.test_mcode_seq = m.mcode_seq"
                            		                        
            		                                        Set MindRS = conn_mind.Execute(sql)
						                                        Do While not MindRS.EOF			  
                                        					  
					                                             If MindRS("result") > -1 Then
					                                             result = result&MindRS("code")&":"&Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")&"; "
					                                             ElseIf Len(MindRS("result_txt")) > 0 Then
					                                                result = result&MindRS("code")&":"&MindRS("result_txt")&"; "
					                                                If IsNumeric(result) Then
					                                                 result = result&MindRS("code")&":"&Round(result,2)&" "&MindRS("test_units")&"; "
					                                                End If
					                                             End If
					                                           
					                                            
					                                            MindRS.MoveNext
							                                     Loop
                                        					   
					                                            MindRS.Close
					                                            Set MindRS = Nothing
						                            End IF
						             End If%>
						             <tr>
						             
						                <TD align="center"><input type=text name="txtDueDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 value="<%=objRS1("DueDate")%>">&nbsp;</TD>
						                <TD align="center"> <font size= -2><%=objRS1("ActualDate")%>&nbsp;</font></TD>
						                <TD align="center"> <font size= -2><%=result%>&nbsp;</font></TD>
						                <input type="hidden" name="txtActualDate<%=objRS1("ScreenID")%>" value="<%=objRS1("ActualDate")%>" >
						                <TD align="center"><input type=text name="txtComment<%=objRS1("ScreenID")%>" maxlength=1000  size=30 value="<%=objRS1("Comment")%>">&nbsp;</TD>
						             </tr>
						             <%
						             objRS1.MoveNext
							            Loop
							            %>
							            
							          
						    </Table>
						    
						    <%	objRS1.Close
					        Set objRS1 = Nothing %>
						  <hr color="#191995">
						            <font face="Arial Black">Medication Management</font><br />
						            
						            <%		

		If Request.Form("btnSubmit") = "Back" and Len(Request.Form("txtMonths"))>0 Then
		newmonths=Cint(Request.Form("txtMonths"))
		oldmonths=Cint(Request.Form("PreviousMonths"))
		monthsback= oldmonths + newmonths
		Elseif Request.Form("btnSubmit") = "Save" then
		monthsback=Cint(Request.Form("txtMonths"))
		else
		monthsback=6
		end if%>

		<input type="hidden" name="PreviousMonths" value=<%=monthsback%> >		
		

		<table border=0 cellpadding="0" cellspacing="0" width="100%" >
		<tr>
				<td>Go <input type="text" name="txtMonths" size=4  value="6">months
					<input type=submit name=btnSubmit value="Back" ></td>
		</tr>
		</table>						
															
					<br>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Dose</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Frequency</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<%	Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Steroid' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null )  order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="6"><font face="Arial Black">Steroid</font></td>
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
							<td align="center"><input type=text name="txtNewSteroidDose" size=15 maxlength=50></td>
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
							
							<td align="center"><input type=text name="txtNewSteroidComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							<td><input type=text name="txtStartDateIm<%=objRS1("ImmunoID")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS1("StartDate")%>"></td>
							<td><input type=text name="txtStopDateIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4"></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Immuno")="Pred" Then Response.Write "Selected"%>>Pred
											<Option <% If objRS1("Immuno")="Methylpred" Then Response.Write "Selected"%>>Methylpred
											</Select>
											</td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" size=15 maxlength=50 value="<%=objRS1("Dose")%>"></td>
							<td align="center"><Select name="txtFrequencyIm<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." or objRS1("Frequency")="Twice a day" Then Response.Write "Selected"%>>Twice a day
											<Option <% If objRS1("Frequency")="B.I.W." or objRS1("Frequency")="Twice a week" Then Response.Write "Selected"%>>Twice a week
											<Option <% If objRS1("Frequency")="T.I.D." or objRS1("Frequency")="Three times a day" Then Response.Write "Selected"%>>Three times a day
											<Option <% If objRS1("Frequency")="Every 12 hours" Then Response.Write "Selected"%>>Every 12 hours
											<Option <% If objRS1("Frequency")="Q.O.D." or objRS1("Frequency")="Every other day"  Then Response.Write "Selected"%>>Every other day
											<Option <% If objRS1("Frequency")="Q.O.W." or objRS1("Frequency")="Every other week"  Then Response.Write "Selected"%>>Every other week
											<Option <% If objRS1("Frequency")="Q.I.D." or objRS1("Frequency")="Four times a day"  Then Response.Write "Selected"%>>Four times a day
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="On Hold" Then Response.Write "Selected"%>>On Hold
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							
							<td align="center"><input type=text name="txtCommentIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33 ></td>
								
							
						</tr>
						<tr>    <td colspan=5><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='TCell Inhibitor' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null )  order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="6"><font face="Arial Black">T-Cell Activation Inhibitor</font></td>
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
											<Option value="Modified CSA">Modified CSA
											<Option value="Neoral">Neoral
											<Option value="Prograf">Prograf
											<Option value="Sirolimus">Sirolimus
											<Option value="Tac">Tac
											</Select>
											</td>
							<td align="center"><input type=text name="txtNewTCellDose" size=15 maxlength=50></td>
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
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							
							<td align="center"><input type=text name="txtNewTCellComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							<td><input type=text name="txtStartDateIm<%=objRS1("ImmunoID")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS1("StartDate")%>"></td>
							<td><input type=text name="txtStopDateIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text5"></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option value="Abatacept" <% If objRS1("Immuno")="Abatacept" Then Response.Write "Selected"%>>Abatacept
											<Option value="Belatacept" <% If objRS1("Immuno")="Belatacept" Then Response.Write "Selected"%>>Belatacept
											<Option value="CSA" <% If objRS1("Immuno")="CSA" Then Response.Write "Selected"%>>CSA
											<Option value="Everolimus" <% If objRS1("Immuno")="Everolimus" Then Response.Write "Selected"%>>Everolimus
											<Option value="Modified CSA" <% If objRS1("Immuno")="Modified CSA" Then Response.Write "Selected"%>>Modified CSA
											<Option value="Neoral" <% If objRS1("Immuno")="Neoral" Then Response.Write "Selected"%>>Neoral
											<Option value="Prograf" <% If objRS1("Immuno")="Prograf" Then Response.Write "Selected"%>>Prograf
											<Option value="Sirolimus" <% If objRS1("Immuno")="Sirolimus" Then Response.Write "Selected"%>>Sirolimus
											<Option value="Tac" <% If objRS1("Immuno")="Tac" Then Response.Write "Selected"%>>Tac
											</Select>
											</td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" size=15 maxlength=50 value="<%=objRS1("Dose")%>"></td>
							<td align="center"><Select name="txtFrequencyIm<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." or objRS1("Frequency")="Twice a day" Then Response.Write "Selected"%>>Twice a day
											<Option <% If objRS1("Frequency")="B.I.W." or objRS1("Frequency")="Twice a week" Then Response.Write "Selected"%>>Twice a week
											<Option <% If objRS1("Frequency")="T.I.D." or objRS1("Frequency")="Three times a day" Then Response.Write "Selected"%>>Three times a day
											<Option <% If objRS1("Frequency")="Every 12 hours" Then Response.Write "Selected"%>>Every 12 hours
											<Option <% If objRS1("Frequency")="Q.O.D." or objRS1("Frequency")="Every other day"  Then Response.Write "Selected"%>>Every other day
											<Option <% If objRS1("Frequency")="Q.O.W." or objRS1("Frequency")="Every other week"  Then Response.Write "Selected"%>>Every other week
											<Option <% If objRS1("Frequency")="Q.I.D." or objRS1("Frequency")="Four times a day"  Then Response.Write "Selected"%>>Four times a day
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="On Hold" Then Response.Write "Selected"%>>On Hold
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							
							<td align="center"><input type=text name="txtCommentIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33 ></td>
								
							
						</tr>
						<tr>    <td colspan=5><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antimetabolite' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null )  order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="6"><font face="Arial Black">Antimetabolite</font></td>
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
							<td align="center"><input type=text name="txtNewAntimetDose" size=15 maxlength=50></td>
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
											<Option >every other week
											<Option value="Weekly">Weekly
											<Option value="2x/Week">2x/Week
											<Option value="On Hold">On Hold
											<Option value="Other">Other
											</Select></td>
							
							<td align="center"><input type=text name="txtNewAntimetComment" size=33 ></td>
						</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							<td><input type=text name="txtStartDateIm<%=objRS1("ImmunoID")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 value="<%=objRS1("StartDate")%>"></td>
							<td><input type=text name="txtStopDateIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text6"></td>
							<td align="center"><Select name="txtImmuno<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Immuno")="" Then Response.Write "Selected"%>>
											<Option value="AZA" <% If objRS1("Immuno")="AZA" Then Response.Write "Selected"%>>AZA
											<Option value="Cytoxan" <% If objRS1("Immuno")="Cytoxan" Then Response.Write "Selected"%>>Cytoxan
											<Option value="DSG" <% If objRS1("Immuno")="DSG" Then Response.Write "Selected"%>>DSG
											<Option value="Leflunomide" <% If objRS1("Immuno")="Leflunomide" Then Response.Write "Selected"%>>Leflunomide
											<Option value="MMF" <% If objRS1("Immuno")="MMF" Then Response.Write "Selected"%>>MMF
											<Option value="MMF Generic" <% If objRS1("Immuno")="MMF Generic" Then Response.Write "Selected"%>>MMF Generic
											<Option value="Myfortic" <% If objRS1("Immuno")="Myfortic" Then Response.Write "Selected"%>>Myfortic
											</Select>
											</td>
							<td align="center"><input type=text name="txtDoseIm<%=objRS1("ImmunoID")%>" size=15 maxlength=50 value="<%=objRS1("Dose")%>"></td>
							<td align="center"><Select name="txtFrequencyIm<%=objRS1("ImmunoID")%>">
											<Option <% If objRS1("Frequency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Frequency")="One dose" Then Response.Write "Selected"%>>One dose
											<Option <% If objRS1("Frequency")="Daily" Then Response.Write "Selected"%>>Daily
											<Option <% If objRS1("Frequency")="B.I.D." or objRS1("Frequency")="Twice a day" Then Response.Write "Selected"%>>Twice a day
											<Option <% If objRS1("Frequency")="B.I.W." or objRS1("Frequency")="Twice a week" Then Response.Write "Selected"%>>Twice a week
											<Option <% If objRS1("Frequency")="T.I.D." or objRS1("Frequency")="Three times a day" Then Response.Write "Selected"%>>Three times a day
											<Option <% If objRS1("Frequency")="Every 12 hours" Then Response.Write "Selected"%>>Every 12 hours
											<Option <% If objRS1("Frequency")="Q.O.D." or objRS1("Frequency")="Every other day"  Then Response.Write "Selected"%>>Every other day
											<Option <% If objRS1("Frequency")="Q.O.W." or objRS1("Frequency")="Every other week"  Then Response.Write "Selected"%>>Every other week
											<Option <% If objRS1("Frequency")="Q.I.D." or objRS1("Frequency")="Four times a day"  Then Response.Write "Selected"%>>Four times a day
											<Option <% If objRS1("Frequency")="Weekly" Then Response.Write "Selected"%>>Weekly
											<Option <% If objRS1("Frequency")="On Hold" Then Response.Write "Selected"%>>On Hold
											<Option <% If objRS1("Frequency")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							
							<td align="center"><input type=text name="txtCommentIm<%=objRS1("ImmunoID")%>" value="<%=objRS1("Comment")%>" size=33 ></td>
								
							
						</tr>
						<tr>    <td colspan=5><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="12%" bgcolor="#dbdbdb">Start Date <font color="Red">*</font></td>
							<td align="center" width="12%" bgcolor="#dbdbdb">Stop Date</td>
							<td align="center" width="30%" bgcolor="#dbdbdb">Medication <font color="Red">*</font></td>
							<td align="center" width="20%" bgcolor="#dbdbdb">Dose/Frequency</td>
							<td align="center" width="10%" bgcolor="#dbdbdb">Route</td>
							<td align="center" width="16%" bgcolor="#dbdbdb">Comment</td>
						</tr>
						<%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Antiviral' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					    <tr><td colspan="5"><font face="Arial Black">Antiviral</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Antiviral'  order by med" , oConn, 1, 3%>
							<td><input type=text name=txtNewAntivStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewAntivStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewAntivMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewAntivDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewAntivRoute" value="Oral" size=15 ></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewAntivComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text108"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text109"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select19">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text110"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text111"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea35"><%=objRS1("Comment")%></textarea></td>
												
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Beta Blocker' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Beta Blocker</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Beta Blocker'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewBetaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text8"></td>
							<td><input type=text name=txtNewBetaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text9"></td>
							<td align="center"><Select name=txtNewBetaMedication ID="Select2">
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewBetaDose" size=15 maxlength=50 ID="Text10"></td>
							<td align="center"><input type=text name="txtNewBetaRoute" value="Oral" size=15 ID="Text32"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewBetaComment" ID="Textarea3"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>"  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text51"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text52"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select6">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text53"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text54"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea18"><%=objRS1("Comment")%></textarea></td>
							
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing
				
						
						
						 Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Diuretic' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') )  or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
						<tr><td colspan="5"><font face="Arial Black">Diuretic</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Diuretic' order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewDiureticStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewDiureticStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewDiureticMedication>
											<Option value="">
							<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select>
										</td>
							<td align="center"><input type=text name="txtNewDiureticDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewDiureticRoute" value="Oral" size=15></td>
											
							<td align="center"><textarea rows=2 cols=18 name="txtNewDiureticComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
														
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>"  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" >
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text30"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ><%=objRS1("Comment")%></textarea></td>
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing

							
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category='Hepatic Encephal' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Hepatic Encephalopathy</font></td>
						</tr>
						<tr><% Set objRSMed = Server.CreateObject("ADODB.Recordset")
						objRSMed.Open "Select * From MedsList Where Category='Hepatic Encephal'  order by med" , oConn, 1, 3%>

							<td><input type=text name=txtNewEncephaStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td><input type=text name=txtNewEncephaStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center"><Select name=txtNewEncephaMedication>
											<Option value="">
								<%Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>"><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%></Select>
											</td>
							<td align="center"><input type=text name="txtNewEncephaDose" size=15 maxlength=50></td>
							<td align="center"><input type=text name="txtNewEncephaRoute" value="Oral" size=15 ID="Text36"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewEncephaComment"></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>"  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text69"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text70"></td>
							<td align="center"><Select name="txtMedication<%=objRS1("MedID")%>" ID="Select14">
							<%objRSMed.MoveFirst
							Do While Not objRSMed.EOF%>
											<Option value="<%=objRSMed("Med")%>" <% If objRS1("Medication")=objRSMed("Med") Then Response.Write "Selected"%>><%=objRSMed("Med")%></option>
											<%
							objRSMed.MoveNext
							Loop%>
											</Select></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text71"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text72"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea24"><%=objRS1("Comment")%></textarea></td>
						
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
					'Close and dereference database objects
					objRSMed.Close
					Set objRSMed = Nothing

					objRS1.Close
					Set objRS1 = Nothing

					
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Category ='Other' and ( (StopDate >= DateAdd(day,-(30*"&monthsback&"),'"&date()&"') ) or StopDate is Null ) order by StartDate Desc" , oConn, 1, 3%>
					<tr><td colspan="5"><font face="Arial Black">Other</font></td>
						</tr>
						<tr>
							<td><input type=text name=txtNewOtherStartDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text96"></td>
							<td><input type=text name=txtNewOtherStopDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text97"></td>
							<td align="center"><input type=text name="txtNewOtherMedication" size=15 ID="Text98">
											</td>
							<td align="center"><input type=text name="txtNewOtherDose" size=15 maxlength=50 ID="Text99"></td>
							<td align="center"><input type=text name="txtNewOtherRoute" value="Oral" size=15 ID="Text100"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtNewOtherComment" ></textarea></td>
							</tr>
						<%Do While not objRS1.EOF %>
						<tr>
							
							
							<td><input type=text name=txtStartDate<%=objRS1("MedID")%> value="<%=objRS1("StartDate")%>"  size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text102"></td>
							<td><input type=text name=txtStopDate<%=objRS1("MedID")%> value="<%=objRS1("StopDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text103"></td>
							<td align="center"><input type=text name=txtMedication<%=objRS1("MedID")%> value="<%=objRS1("Medication")%>" size=15  maxlength=150 ID="Text104"></td>
							<td align="center"><input type=text name=txtdose<%=objRS1("MedID")%> value="<%=objRS1("Dose")%>" size=15  maxlength=50 ID="Text105"></td>
							<td align="center"><input type=text name=txtRoute<%=objRS1("MedID")%> value="<%=objRS1("Route")%>" size=15  maxlength=10 ID="Text106"></td>
							<td align="center"><textarea rows=2 cols=18 name="txtComment<%=objRS1("MedID")%>" ID="Textarea34"><%=objRS1("Comment")%></textarea></td>
						
							
						</tr>
						<tr>    <td colspan="5"><font size="-2">started by : <%=objRS1("StartedBy")%></font>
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
						

					</table>
						            
					<br />       
						            
					 <b>Medication Assistance Program:</b><textarea rows=3 cols=75 name=txtMedAssistance><%=objRS("MedAssistance")%></textarea>   	            
						            
						            
						            
						            
						            
						            
						     <hr color="#191995">
						                <font face="Arial Black">End Care</font><br />
					                    End of Management date:<input type=text name="txtTerminatedDate" onBlur="validate_date(this,'Terminated Date')" value="<%=objRS("TerminatedDate")%>" maxlength=10 size=10 >
					                    Reason:<Select name="txtReasonTerminated" >
									                <Option <% If objRS("ReasonTerminated")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ReasonTerminated")="Deceased" Then Response.Write "Selected"%>>Deceased
									                <Option <% If objRS("ReasonTerminated")="Discharged from Hepatology" Then Response.Write "Selected"%>>Discharged from Hepatology
									                <Option <% If objRS("ReasonTerminated")="Insurance issue" Then Response.Write "Selected"%>>Insurance issue
									                <Option <% If objRS("ReasonTerminated")="Patient decision" Then Response.Write "Selected"%>>Patient decision
									                <Option <% If objRS("ReasonTerminated")="Relocated" Then Response.Write "Selected"%>>Relocated
									                </Select>
					                    <br />Reason Other: <input type=text name="txtReasonTerminatedComment" value="<%=objRS("ReasonTerminatedComment")%>" maxlength=500 size=80 >
					<hr color="#191995">
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td><%if Session("user_id")="mpeccoud" or Session("user_id")="dpguzek" or Session("user_id")="suziem" then %>
								<input type="hidden" name="txtHepID" value=<%=objRS("HepID")%> >
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								<%end if %>
								</form></td>
							<td><form target="report" action="LetterPatientSchedule.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							    <input type="hidden" name="txtHepID" value=<%=objRS("HepID")%> >
								<input type=submit name=btnSubmit value="Patient Reminder Letter" >
								</form></td>	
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

        conn_mind.Close
		Set conn_mind = Nothing
		
		conn_mindh.Close
		Set conn_mindh = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


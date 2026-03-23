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



function validateSubmission(){
return confirm("Are you sure you want to send the note to ORCA/Mind?");
}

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
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim objParm1
					Dim objParm2
					Dim oConn
					Dim objRS3
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adText
					Dim MRN 
					Dim iReason
					Dim donorFlag
					Dim conn_tatyana
					Dim valCre
					Dim valBili
					Dim valINR
					Dim myMail
					Dim patientList
					Dim patientList2
					Dim valMELDDate
					Dim valMELD
					Dim valColor
					Dim objRSCre
					Dim objRSDelete
					Dim AgendaDate
					Dim objRSBili
					Dim objRSINR
					Dim mindRS
					Dim apptDt
					Dim UMRN
					Dim mindRS1
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Dim NurseName
					Dim InsTxt
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim SeeAll
					SeeAll = 0

                    apptDt = ""

				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				
				
				Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					


				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
			
			If Request.Form("btnSubmit") = "See All" or Request.Form("txtSeeAll")=1 Then	
			   NurseName = "(Nurse = 'Janette Morantes' OR Nurse = 'David Villez' OR Nurse = 'Kelly Burman' OR Nurse = 'Arlyn Alm' OR Nurse = 'Janette Morantes (2)' OR Nurse = 'Arlyn Alm (2)')"
			   SeeAll = 1
			Else   	
					
					If Session("user_id") ="kburman" then
					    NurseName = "(Nurse = 'Kelly Burman')"
					elseif Session("user_id") ="dvillez" then
					    NurseName = "(Nurse = 'David Villez')"  
					elseif Session("user_id") ="morantes" then
					    NurseName = "(Nurse = 'Janette Morantes')"
				    elseif Session("user_id") ="aalm" then
					    NurseName = "(Nurse = 'Arlyn Alm')"
					else
					    NurseName = "(Nurse = 'Janette Morantes' OR Nurse = 'David Villez'  OR Nurse = 'Kelly Burman' OR Nurse = 'Arlyn Alm' OR Nurse = 'Janette Morantes (2)' OR Nurse = 'Arlyn Alm (2)')"
					End If
			End If		
					

				'Set required variables
				adCmdText = 1
				
If Request.Form("btnSubmit") = "Update Diagnosis and Status" Then

               

                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from max_adm.qUpdateAgendaDx where  CommitteeDate = '"&Request.Form("txtAgendaDate")&"' order by ReferralDate ", oConn, 1, 3

				Do While not objRS1.EOF
								
					'Start building the SQL string to update  table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PatientStatus = '"& Cstr(objRS1("PatientStatus"))&"'"
					If Len(objRS1("DialysisType"))>0 then
					strSQL = strSQL & ", DialysisType = '"& Cstr(objRS1("DialysisType"))&"'"
					End If
					If Len(objRS1("KPrimDx"))>0 then
					strSQL = strSQL & ", KPDiagnosis = '"&Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"'"
					
					elseIf Len(objRS1("PPrimDx"))>0 then
					strSQL = strSQL & ", KPDiagnosis = '"&Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"'"
					End If
					                

				   'Set the Where clause
					strSQL = strSQL & " Where (PConfID =" & objRS1("PConfID")&") "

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
				
				
End If				

If Request.Form("btnSubmit") = "Save" Then

								
				
				 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where  "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3

				Do While not objRS1.EOF
								
					'Start building the SQL string to update  table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If len(Request.Form("txtAgendaDate"))>0 then
					strSQL = strSQL & ", CommitteeDate = '"&Cstr(Request.Form("txtAgendaDate"))&"'"
					End If
					strSQL = strSQL & ", HospitalNum = '"& Cstr(Request.Form("txtHospitalNum"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", PatientName = '"& Cstr(newstr(Request.Form("txtPatientName"&objRS1("PConfID"))))&"'"
					strSQL = strSQL & ", PatientStatus = '"& Cstr(Request.Form("txtPatientStatus"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", Nurse = '"& Cstr(Request.Form("txtNurse"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", KPDiagnosis = '"& Cstr(Request.Form("txtKPDiagnosis"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", HasLRD = '"& Cstr(Request.Form("txtHasLRD"&objRS1("PConfID")))&"'"	
					strSQL = strSQL & ", Age = '"& Cstr(Request.Form("txtAge"&objRS1("PConfID")))&"'"				
					strSQL = strSQL & ", Sex = '"& Cstr(Request.Form("txtSex"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", OrganType = '"& Cstr(Request.Form("txtOrganType"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", DialysisType = '"& Cstr(Request.Form("txtDialysisType"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"&objRS1("PConfID"))))&"'"
                   
					strSQL = strSQL & ", CommentFC = '"& Cstr(Request.Form("txtCommentFC"&objRS1("PConfID")))&"'"
					
					If Request.Form("txtEmailPCC"&objRS1("PConfID")) = 1 Then
					strSQL = strSQL & ", EmailPCC = 1 "
					Else
					strSQL = strSQL & ", EmailPCC = 0 "
					End If
					strSQL = strSQL & ", RefMD = '"& Cstr(newstr(Request.Form("txtRefMD"&objRS1("PConfID"))))&"'"
                    If Len(Request.Form("txtClinicDate"&objRS1("PConfID")))>0 then			
					strSQL = strSQL & ", ClinicDate = '"& Cstr(Request.Form("txtClinicDate"&objRS1("PConfID")))&"'"				
					Else
					strSQL = strSQL & ", ClinicDate = Null "				
					End If
					strSQL = strSQL & ", Nephrologist = '"& Cstr(newstr(Request.Form("txtNephrologist"&objRS1("PConfID"))))&"'"
                    strSQL = strSQL & ", Surgeon = '"& Cstr(newstr(Request.Form("txtSurgeon"&objRS1("PConfID"))))&"'"
                    strSQL = strSQL & ", DonorName = '"& Cstr(newstr(Request.Form("txtDonorName"&objRS1("PConfID"))))&"'"
                    strSQL = strSQL & ", DonorRelation = '"& Cstr(newstr(Request.Form("txtDonorRelation"&objRS1("PConfID"))))&"'"
                    If Len(Request.Form("txtLRDDate"&objRS1("PConfID")))>0 then			
					strSQL = strSQL & ", LRDDate = '"& Cstr(Request.Form("txtLRDDate"&objRS1("PConfID")))&"'"				
					Else
					strSQL = strSQL & ", LRDDate = Null "				
					End If
                    

				   'Set the Where clause
					strSQL = strSQL & " Where (PConfID =" & objRS1("PConfID")&") "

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
					
					
					
					'Delete patient when removed in checked
					If Request.Form("txtRemoved"&objRS1("PConfID"))=1 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from ProposedCommitteeConf where (PConfID = " &objRS1("PConfID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
					
					
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				
	End If	
	
	If Request.Form("btnSubmit") = "Save" or Request.Form("btnSubmit") = "Add" Then
				
		If len(Request.Form("txtNewHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtNewHospitalNum"))=7 then
				   MRN = Request.Form("txtNewHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtNewHospitalNum"),7)
				   End If
				   
				   'get last clinic appointment
				    sql = "SELECT max(appt_start_dttm)" & _
				       " FROM appt_sch" & _
				       " WHERE pat_no = 'U" &MRN& "'" & _
				       " AND appt_poc IN ('046','079')" & _
				       " AND rev_status = 'A'" & _
				       " AND appt_status in ('AR','COM')" 
				       Set MindRS = conn_mind.Execute(sql)
				       If Not MindRS.EOF Then
				          If len(MindRS(0))>0 then  
				          apptDt = FormatDateTime(MindRS(0), 2)
				          End If
				       Else
				          apptDt = ""
				       End If
				       MindRS.Close
				       Set MindRS = Nothing
				   
				  
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'New' "
					           
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           					            
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					            
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            If Len(apptDt)>0 then
					             strInsert = strInsert & ", ClinicDate"
					             strValues = strValues &", '" & Cstr(apptDt)&"' "
					            ElseIf Len(objRS1("ClinicAppointDate"))>0 then
					             strInsert = strInsert & ", ClinicDate"
					             strValues = strValues &", '" & Cstr(objRS1("ClinicAppointDate"))&"' "
					            End If
					            
					           	If Len(objRS1("Nephrologist"))>0 then				            
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					            
					            
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if
		If len(Request.Form("txtReferralHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtReferralHospitalNum"))=7 then
				   MRN = Request.Form("txtReferralHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtReferralHospitalNum"),7)
				   End If
				   
				   'get last clinic appointment
				    sql = "SELECT max(appt_start_dttm)" & _
				       " FROM appt_sch" & _
				       " WHERE pat_no = 'U" &MRN& "'" & _
				       " AND appt_poc IN ('046','079')" & _
				       " AND rev_status = 'A'" & _
				       " AND appt_status in ('AR','COM')" 
				       Set MindRS = conn_mind.Execute(sql)
				       If Not MindRS.EOF Then
				          If len(MindRS(0))>0 then  
				          apptDt = FormatDateTime(MindRS(0), 2)
				          End If
				       Else
				          apptDt = ""
				       End If
				       MindRS.Close
				       Set MindRS = Nothing
				   
				  
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'Referral Review' "
					           
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           					            
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					            
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            If Len(apptDt)>0 then
					             strInsert = strInsert & ", ClinicDate"
					             strValues = strValues &", '" & Cstr(apptDt)&"' "
					            ElseIf Len(objRS1("ClinicAppointDate"))>0 then
					             strInsert = strInsert & ", ClinicDate"
					             strValues = strValues &", '" & Cstr(objRS1("ClinicAppointDate"))&"' "
					            End If
					            
					           	If Len(objRS1("Nephrologist"))>0 then				            
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					            
					            
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if		
				
		If len(Request.Form("txtTeamHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtTeamHospitalNum"))=7 then
				   MRN = Request.Form("txtTeamHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtTeamHospitalNum"),7)
				   End If
				   
				  				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                
					           
					            strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'Team' "
					            
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					           
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            
					            If Len(objRS1("Nephrologist"))>0 then
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					           
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if
				
				If len(Request.Form("txtSurgHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtSurgHospitalNum"))=7 then
				   MRN = Request.Form("txtSurgHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtSurgHospitalNum"),7)
				   End If
				   
				  				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                
					           
					            strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'SurgicalReview' "
					            
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					           
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            
					            If Len(objRS1("Nephrologist"))>0 then
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					           
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if	
				
		If len(Request.Form("txtRevisitHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtRevisitHospitalNum"))=7 then
				   MRN = Request.Form("txtRevisitHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtRevisitHospitalNum"),7)
				   End If
				   
				  				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                
					           
					            strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'Revisit' "
					            
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					           
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            
					            If Len(objRS1("Nephrologist"))>0 then
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					           
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if			
					
				
		If len(Request.Form("txtStatusReviewHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtStatusReviewHospitalNum"))=7 then
				   MRN = Request.Form("txtStatusReviewHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtStatusReviewHospitalNum"),7)
				   End If
				   
				  				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                                
					           
					            strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'StatusReview' "
					            
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           
					            If Len(objRS1("DialysisType"))>0 then
					            strInsert = strInsert & ", DialysisType"
					            strValues = strValues &", '" & Cstr(objRS1("DialysisType"))&"' "
					            End If
					            
					           
					            
					            strInsert = strInsert & ", Sex"
					            strValues = strValues &", '" & Cstr(objRS1("Gender"))&"' "
					            
					            strInsert = strInsert & ", Age"
					            strValues = strValues &", " & Int((Date()-objRS1("DOB"))/365.25)&" "
					            
					            If Len(objRS1("HasLRD"))>0 then
					            strInsert = strInsert & ", HasLRD"
					            strValues = strValues &", '" & Cstr(objRS1("HasLRD"))&"' "
					            End If
					            
					            If objRS1("Organ")="Kidney" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'P' "
					            If Len(objRS1("PPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("PPrimDx"),Len(objRS1("PPrimDx"))-6))&"' "
					            End If
					            ElseIf objRS1("Organ")="Kidney&Pancreas" then
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'KP' "
					            If Len(objRS1("KPrimDx"))>0 then
					            strInsert = strInsert & ", KPDiagnosis"
					            strValues = strValues &", '" & Cstr(Right(objRS1("KPrimDx"),Len(objRS1("KPrimDx"))-6))&"' "
					            End If
					            End If
					            
					            
					            If Len(objRS1("Nephrologist"))>0 then
					            strInsert = strInsert & ", Nephrologist"
					            strValues = strValues &", '" & Cstr(objRS1("Nephrologist"))&"' "
					            End If
					           
					          
					            If not objRS2.EOF then
                                strInsert = strInsert & ", RefMD"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("FName")&" "&objRS2("LName")))&"' "
					            End If
                                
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if
				
				If len(Request.Form("txtLRDHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtLRDHospitalNum"))=7 then
				   MRN = Request.Form("txtLRDHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtLRDHospitalNum"),7)
				   End If
				   
				   
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') and (Status='In Workup' or Status='Activated') order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                    
                                Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				                objRS2.Open "Select * from max_adm.listReferringMD where PatientID = '"&CStr(objRS1("PatientID"))&"'  ", oConn, 1, 3
                     
                 
                    		    strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Kidney/Pancreas',  '" &Cstr(objRS1("HospitalNum"))&"'  "
                                
                               
					            strInsert = strInsert & ", PresentationType"
					            strValues = strValues &", 'LRD' "
					           
                                
                                If Len(objRS1("EmployFName"))>0 then
                                strInsert = strInsert & ", Nurse"
					            strValues = strValues &", '" & Cstr(objRS1("EmployFName")&" "&objRS1("EmployLName"))&"' "
					            End If
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            If Len(objRS1("PatientStatus"))>0 then
					            strInsert = strInsert & ", PatientStatus"
					            strValues = strValues &", '" & Cstr(objRS1("PatientStatus"))&"' "
					            End If
					            
					           				            
					           
					            strInsert = strInsert & ", OrganType"
					            strValues = strValues &", 'K' "
					            
					            
					                                          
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
						        
						        objRS2.Close
			    	            Set objRS2 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
             
				
				End if
		      
        End If
        
        
        If Request.Form("btnSubmit") = "Send Email to Attendings" Then
        
        Response.write "<font color=red>Email to Attendings sent via MAX! (and you CCed)</font>"	 
				
				        'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent KP Selection Committee"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							
					        myMail.TextBody=""
							myMail.TextBody="KP Transplant Selection Committee from "&Request.Form("txtAgendaDate")&" is requesting that the Summary Notes are authenticated and sent to your patient's medical records. "&vbCRLF  &" Go to https://max.amc.washington.edu/default.aspx?tab=SCA&page=vbs/reports/KPCommitteeMinutes.asp "
							
									
							myMail.To="nleca@u.washington.edu; icastro@uw.edu; chrisbl@u.washington.edu; narora@u.washington.edu; yharn1@uw.edu"
							'myMail.To="mpeccoud@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
			
        
        
        End If 
        
        
        If Request.Form("btnSubmit") = "Send Email to FC" Then
        
                'Build list of patients to include in email
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where  "&NurseName&" and  Organ = 'Kidney/Pancreas' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3

                Do While not objRS1.EOF
								
					'Start building the SQL string to update  table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", CommentFC = '"& Cstr(Request.Form("txtCommentFC"&objRS1("PConfID")))&"'"
					
				   'Set the Where clause
					strSQL = strSQL & " Where (PConfID =" & objRS1("PConfID")&") "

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


                 'Build list of patients to include in email
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' and Len(CommentFC) > 0 order by CommentFC ", oConn, 1, 3

                patientList = ""
             
				Do While not objRS1.EOF
				    
				    patientList = patientList&" "&objRS1("CommentFC")&" for "&objRS1("PatientName")&" U"&replace(objRS1("HospitalNum"),"-","")&vbCRLF &vbCRLF
				  
				
				objRS1.MoveNext
			    Loop
			    objRS1.Close
				Set objRS1 = Nothing
				
				
			    			
			If Len(patientList)>0  then
			
			Response.write "<font color=red>Email to Financial Counselors sent via MAX! (and you CCed)</font>"	 
				
				        'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent KP Selection Committee Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							
					        myMail.TextBody=""
							if Len(patientList)>0 then
							myMail.TextBody="KP Transplant Selection Committee from "&Request.Form("txtAgendaDate")&" is requesting the following: "&vbCRLF &patientList
							end if
							
									
							myMail.To="kpesce@u.washington.edu; parvani@u.washington.edu; fact_transplant@uw.edu; rize@u.washington.edu; alanbang@u.washington.edu;khn4@u.washington.edu; ranumkl@u.washington.edu; cjma@u.washington.edu; bcpan@u.washington.edu;ajfernan@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
				End If	
					
        
        End If
        
        If Request.Form("btnSubmit") = "Send Email for Letter" Then
        
             'Build list of patients to include in email
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3

                Do While not objRS1.EOF
								
					'Start building the SQL string to update  table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					If Request.Form("txtEmailPCC"&objRS1("PConfID")) = 1 Then
					strSQL = strSQL & ", EmailPCC = 1 "
					Else
					strSQL = strSQL & ", EmailPCC = 0 "
					End If
					

				   'Set the Where clause
					strSQL = strSQL & " Where (PConfID =" & objRS1("PConfID")&") "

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


                 'Build list of patients to include in email
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' and EmailPCC = 1 order by Nurse", oConn, 1, 3

                patientList = ""
             
				Do While not objRS1.EOF
				    patientList = patientList&objRS1("PatientName")&" U"&replace(objRS1("HospitalNum"),"-","")&" ("&objRS1("Nurse")&")"&vbCRLF&vbCRLF
				     
				objRS1.MoveNext
			    Loop
			    objRS1.Close
				Set objRS1 = Nothing
			    			
			If Len(patientList)>0  then
			
			Response.write "<font color=red>Email to Patient Coordinators sent via MAX! (and you CCed)</font>"	 
				
				        'Sent notification email

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent KP Selection Committee Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody="KP Transplant Selection Committee from "&Request.Form("txtAgendaDate")&" is requesting Letter to be sent to the following patients: "&vbCRLF &patientList
							myMail.To="ranumkl@u.washington.edu; cjma@u.washington.edu; bcpan@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
				End If	
        
        
        End If
				    
				   if len(Request.Form("txtCommitteeDate"))>0 then 
				        AgendaDate = Request.Form("txtCommitteeDate")
				    elseif Len(Request.Form("txtAgendaDate"))>0 then
				        AgendaDate = Request.Form("txtAgendaDate")
				    else
    				   	 AgendaDate = Request.QueryString ("Conf")
					end if %>
					
					<%
						
						adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Agenda for Committee Conference</b></font></td>
					</tr>
					</table>
					
				
					<%if Session("user_id") ="mpeccoud" or Session("user_id") ="kburman" or Session("user_id") ="dvillez" or Session("user_id") ="morantes" or Session("user_id") ="aalm"  then %>
                          <form action="ProposedKPAgenda.asp" method=post name=frmDisplay>
                          <input type="hidden" name=txtCommitteeDate value="<%=AgendaDate%>" />
                          <input type=submit name="btnSubmit" value="See All"><br /><br />
                         </form>
                         <%end if%>
							
                    <form action="ProposedKPAgenda.asp" method=post name=frmDisplay>
                    <input type="hidden" name="txtSeeAll" value=<%=SeeAll%> >
					<h2>Kidney/Pancreas Transplant Meeting Date:  
							
							<input type="hidden" name="Action" value="SelectDate">
							<input type=text name=txtCommitteeDate onBlur="validate_date(this,'Committee Date')"   size=10 value="<%=AgendaDate%>" > 
							<input type=submit name=btnSubmit value="Go">
							<input type="hidden" name="txtAgendaDate" value="<%=AgendaDate%>">	
										
                    <br />
                   </h2>
                    <%if len(AgendaDate)>0  then %>
                    
                     <%if Session("user_id") ="mpeccoud" or  Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm"  or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma" then %>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
						
					
                         <br />
                        <b>Revisit</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtRevisitHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						</TR>
						 <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where  "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Revisit' and not PatientStatus  like '%Active%' ORDER BY PatientStatus, PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
						
						
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                        InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If
                        
                        %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                   </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						             <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						             <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                   <br />Surg: 
						                   <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					        objRS2.Close
					         Set objRS2 = Nothing
					         
							objRS.MoveNext
						
						Loop
						objRS.Close
					   Set objRS = Nothing
					   %>
					   
					   
					    <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where  "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Revisit' and PatientStatus like '%Active%' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
						
						
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                        InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and  OrderNum='1'  and Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If
                       
                        %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                   </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						             <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						             <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                   <br />Surg: 
						                   <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					         objRS2.Close
					         Set objRS2 = Nothing
					         
					      
					         
							objRS.MoveNext
						
						Loop
						objRS.Close
					   Set objRS = Nothing
					   %>
					   
						</table>
						<br />
						<%if Session("user_id") ="mpeccoud"  or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
                         	<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where  "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Team' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
                         <br />
                        <b>Team</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtTeamHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						</TR>
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                       
                        InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and  Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If
                        
                        %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                   </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						             <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						             <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                   <br />Surg: 
						                   <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					         objRS2.Close
					         Set objRS2 = Nothing
					        
					         
							objRS.MoveNext
						
						Loop
						objRS.Close
					   Set objRS = Nothing
					  %>
						</table>
						<br />
                    
                    <%if Session("user_id") ="mpeccoud" or  Session("user_id") ="kburman" or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="aalm"  or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl"  or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
                    <input type=submit name="btnSubmit" value="Save"><br />
                    <%end if %>
						
					</h2>	
						
					
					

						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'SurgicalReview' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                        <b>Surgical Review</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtSurgHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						</TR>
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                        InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and  Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If
                       
                            %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                 </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						                <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						                <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                  <br />Surg: 
						                  <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					       objRS2.Close
					         Set objRS2 = Nothing
					         
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing
					   
					
					   %>
						</table>
						<br />
						
						<%if Session("user_id") ="mpeccoud" or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
                         
                         
                     
                        
                       
                         
                                               
                        <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'StatusReview' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
                        
                        <br />
                        <b>Status Review</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Attendings_____</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtStatusReviewHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						</TR>
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                     InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and  Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If
                        %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                   </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						            <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                   <br />Surg: 
						                   <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					          objRS2.Close
					         Set objRS2 = Nothing
					      
					         
							objRS.MoveNext
						
						Loop
						objRS.Close
					   Set objRS = Nothing
					  %>
						</table>
						<br />
						<%if Session("user_id") ="mpeccoud" or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
                       
                        <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'New' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                        <b>New</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">_____Date_Seen_____</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtNewHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						</TR>
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                         InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and  Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If   %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                 </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						                <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						                <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center">On: <input type=text onBlur="validate_date(this,'Seen Date')"  name=txtClinicDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("ClinicDate")%>" > 
						                  <br /> Neph: <input type=text name=txtNephrologist<%=objRS("PConfID")%>  size=10 value="<%=objRS("Nephrologist")%>" >
						                  <br />Surg: 
						                  <Select name="txtSurgeon<%=objRS("PConfID")%>" >
											<Option <% If objRS("Surgeon")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Surgeon")="Baktha" Then Response.Write "Selected"%>>Baktha
											<Option <% If objRS("Surgeon")="Kling" Then Response.Write "Selected"%>>Kling
											<Option <% If objRS("Surgeon")="Montenovo" Then Response.Write "Selected"%>>Montenovo
											<Option <% If objRS("Surgeon")="Rayhill" Then Response.Write "Selected"%>>Rayhill
											<Option <% If objRS("Surgeon")="Sibulesky" Then Response.Write "Selected"%>>Sibulesky
											</Select> 
											</TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					         
					          objRS2.Close
					         Set objRS2 = Nothing
					       
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing
					   
					
					   %>
						</table>
						<br>
						
						 <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Referral Review' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>

                        <b>Referral Review</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">FC Request</td>
						<td bgcolor="#dbdbdb" align="center">Letter</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_________Patient_Information_________ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">Dialysis</td>
						<td bgcolor="#dbdbdb" align="center">LD</td>
						<td bgcolor="#dbdbdb" align="center">Age</td>
						<td bgcolor="#dbdbdb" align="center">Sex</td>
						<td bgcolor="#dbdbdb" align="center">Type</td>
						<td bgcolor="#dbdbdb" align="center">Ref. MD</td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtReferralHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
										
						</TR>
						<%Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        
                         InsTxt =""
                        Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				        objRS2.Open "Select * from Insurance where PatientID = '"&objRS("PatientID")&"' and OrderNum='1' and  Inactive=0 and (GroupName like '%Molina%' or PlanName like '%Molina%')", oConn, 1, 3
                        If not objRS2.EOF then
                        InsTxt ="Molina"
                        End If   %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<td align="center"><Select name="txtCommentFC<%=objRS("PConfID")%>" >
											<Option <% If objRS("CommentFC")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CommentFC")="K tx, Clearance to list" Then Response.Write "Selected"%>>K tx, Clearance to list
											<Option <% If objRS("CommentFC")="KP tx, Clearance to list" Then Response.Write "Selected"%>>KP tx, Clearance to list
											<Option <% If objRS("CommentFC")="LK tx, Clearance to list" Then Response.Write "Selected"%>>LK tx, Clearance to list
											<Option <% If objRS("CommentFC")="HK tx, Clearance to list" Then Response.Write "Selected"%>>HK tx, Clearance to list
											<Option <% If objRS("CommentFC")="K tx, Re-verify active status" Then Response.Write "Selected"%>>K tx, Re-verify active status
											<Option <% If objRS("CommentFC")="KP tx, Re-verify active status" Then Response.Write "Selected"%>>KP tx, Re-verify active status
											<Option <% If objRS("CommentFC")="LK tx, Re-verify active status" Then Response.Write "Selected"%>>LK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="HK tx, Re-verify active status" Then Response.Write "Selected"%>>HK tx, Re-verify active status
											<Option <% If objRS("CommentFC")="K tx, Update to activate" Then Response.Write "Selected"%>>K tx, Update to activate
											<Option <% If objRS("CommentFC")="KP tx, Update to activate" Then Response.Write "Selected"%>>KP tx, Update to activate
											<Option <% If objRS("CommentFC")="LK tx, Update to activate" Then Response.Write "Selected"%>>LK tx, Update to activate
											<Option <% If objRS("CommentFC")="HK tx, Update to activate" Then Response.Write "Selected"%>>HK tx, Update to activate
											<Option <% If objRS("CommentFC")="K tx, Living Donor Surgery" Then Response.Write "Selected"%>>K tx, Living Donor Surgery
											<Option <% If objRS("CommentFC")="Initial workup" Then Response.Write "Selected"%>>Initial workup
											<Option <% If objRS("CommentFC")="Clearance to list" Then Response.Write "Selected"%>>Clearance to list
											<Option <% If objRS("CommentFC")="Update to activate" Then Response.Write "Selected"%>>Update to activate
											<Option <% If objRS("CommentFC")="Re-verify active status" Then Response.Write "Selected"%>>Re-verify active status
											<Option <% If objRS("CommentFC")="Multi organ LK" Then Response.Write "Selected"%>>Multi organ LK
											<Option <% If objRS("CommentFC")="Multi organ HK" Then Response.Write "Selected"%>>Multi organ HK
											</Select></td>
						<td align="center"><input type=checkbox name="txtEmailPCC<%=objRS("PConfID")%>" value=1 <%if objRS("EmailPCC") then Response.Write "CHECKED"%>>
						                 </td>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><b>Patient Name: </b><%=objRS("PatientName")%>
						                <br /><b>Diagnosis: </b><input type=text name=txtKPDiagnosis<%=objRS("PConfID")%>  size=22 value="<%=objRS("KPDiagnosis")%>" ></font> 
						                <%if len(InsTxt)>0 then response.write "<font color=green ><br><b>"&InsTxt&"</b></font>" %> </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDialysisType<%=objRS("PConfID")%>  size=15 value="<%=objRS("DialysisType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHasLRD<%=objRS("PConfID")%>  size=5 value="<%=objRS("HasLRD")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtAge<%=objRS("PConfID")%>  size=5 value="<%=objRS("Age")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSex<%=objRS("PConfID")%>  size=5 value="<%=objRS("Sex")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtOrganType<%=objRS("PConfID")%>  size=5 value="<%=objRS("OrganType")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtRefMD<%=objRS("PConfID")%>  size=15 value="<%=objRS("RefMD")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					         
					          objRS2.Close
					         Set objRS2 = Nothing
					       
							objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing
					   
					
					   %>
						</table>
						
						<br />
						
						<%if Session("user_id") ="mpeccoud"  or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"   then %>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
                              
             
                          <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where  "&NurseName&" and Organ = 'Kidney/Pancreas' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'LRD' ORDER BY PatientName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
                        <br />
                        <b>Upcoming LRDs</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb" align="center">LRD Date</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_______Recipient_______ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">_______Donor_______ </td>
						<td bgcolor="#dbdbdb" align="center">_______Relationship_______ </td>
						<td bgcolor="#dbdbdb" align="center">Issues</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtLRDHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						
						
						</TR>
						<%Do While not objRS.EOF
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from max_adm.qWorkupCommittee where PatientID = '"&objRS("PatientID")&"' and (Organ='Kidney' or  Organ='Pancreas'  or Organ='Kidney&Pancreas') order by ReferralDate desc", oConn, 1, 3
                        %>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<input type="hidden" name=txtOrganType<%=objRS("PConfID")%>  value="<%=objRS("OrganType")%>" >
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<TD align="center"><input type=text onBlur="validate_date(this,'LRD Date')"  name=txtLRDDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("LRDDate")%>" > </TD>
						<TD align="center"><a href=<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/PreTxOutcome.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%> target="MAXSummary">U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="left"><font size="-1"><%=objRS("PatientName")%>  </TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDonorName<%=objRS("PConfID")%>  size=20 value="<%=objRS("DonorName")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtDonorRelation<%=objRS("PConfID")%>  size=25 value="<%=objRS("DonorRelation")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=30 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       
						</TR>
							<%
							objRS1.Close
					         Set objRS1 = Nothing
					         
					       
					         
							objRS.MoveNext
						
						Loop
						
					objRS.Close
					   Set objRS = Nothing
					%>
						</table>
						<br />
						<%if Session("user_id") ="mpeccoud"  or Session("user_id") ="morantes" or Session("user_id") ="dvillez" or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
                         <input type=submit name="btnSubmit" value="Save">
                         <input type=submit name="btnSubmit" value="Update Diagnosis and Status"><br /><br />
                         <%end if%>
                         
                         
						
						
					
					
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">

					<tr>
					<%if Session("user_id") ="mpeccoud"  or Session("user_id") ="morantes" or Session("user_id") ="dvillez"  or Session("user_id") ="kburman" or Session("user_id") ="aalm" or Session("user_id") ="dykstrac" or Session("user_id") ="ranumkl" or Session("user_id")="bcpan" or Session("user_id")="cjma"  then %>
					<td><input type=submit name=btnSubmit value="Send Email to FC">
					
					<input type=submit name=btnSubmit value="Send Email for Letter">
					
					<input type=submit name=btnSubmit value="Send Email to Attendings"></td>
					
					<%end if %>
					</form>
					<td align =left><form target="report" action="ProposedKPAgendaPreview.asp" method=post name=frmDisplay>
								<input type="hidden" name=txtCommitteeDate value="<%=AgendaDate%>">
								<input type=submit name=btnSubmit value="Printable Report"></form></td>			
					</tr>
					
					</table>

                <%End If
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


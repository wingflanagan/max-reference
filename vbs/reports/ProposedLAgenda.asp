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
					Dim MRN 
					Dim iReason
					Dim donorFlag
					Dim objCmd4
					Dim conn_tatyana
					Dim valCre
					Dim valBili
					Dim valNa
					Dim valINR
					Dim valMELDDate
					Dim objRSNC
					Dim valMELD
					Dim valMELDNa
					Dim valColor
					Dim objRSCre
					Dim objRSMD
					Dim objRSDelete
					Dim AgendaDate
					Dim objRSBili
					Dim objRSINR
					Dim mindRS
					Dim UMRN
					Dim mindRS1
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Dim attendingID
					attendingID = 0
					Dim lastLReferralID
					
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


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
					
					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
					objRSNC.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3
					

				'Set required variables
				adCmdText = 1
				
	'If Authenticate is pressed save Outcome note 			
                Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3

				Do While not objRS1.EOF			
				
				    if Request.Form("btnSubmit"&objRS1("PConfID")) = "Authenticate" then
                   
                    
                    'Start building the SQL string to update insurance table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
				    strSQL = strSQL & "Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS1("PConfID"))))&"'"
                    strSQL = strSQL & ", OutcomeAuthBy = '" & Cstr(UserRS("UserName"))&"' "
					strSQL = strSQL & ", OutcomeAuthDate = '"&Date &" "&Time&"'"
                    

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
                    
                    'Post communication if Authenticating the outcome note
	                        strInsert = "INSERT INTO Communication (PatientID, ComDate,EmployeeID, Type, Message"
			                strValues = "Values (" &CStr(objRS1("PatientID")) &",'"&Date()& "','" &CStr(objRSNC("EmployeeID"))& "','Medical info', 'Discussed in Selection Conference on "&Request.Form("txtAgendaDate")&": "& Cstr(newstr(Request.Form("txtOutcome"&objRS1("PConfID")))) & "'  "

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
			                
			        'Add Outcome note to Selection Committee screen and CommitteeConf table field CommComments        
	                        Set objRS3 =  Server.CreateObject("ADODB.Recordset")
			            	objRS3.Open "Select ConfID from CommitteeConf Join Workup ON CommitteeConf.ReferralID = Workup.ReferralID where Workup.PatientID = '"&CStr(objRS1("PatientID"))&"' and  Workup.Organ = 'Liver' and CommitteeConf.Committee = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3
            
                            If not objRS3.EOF then
                                
                                'Update CommitteConf CommComments field
                                'Start building the SQL string to update insurance table
					            strSQL = "UPDATE CommitteeConf SET "

					            'Add the value to the SQL string
					            strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"
					            strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS1("PConfID"))))&"'"
						           
					            
					            'Set the Where clause
					            strSQL = strSQL & " Where (ConfID =" &objRS3("ConfID")&") "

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
                            
                            End If
            
                            objRS3.Close
			            	Set objRS3 = Nothing
                            
	                                  
                    End If
				    
				    
				objRS1.MoveNext
			    Loop

				objRS1.Close
				Set objRS1 = Nothing
				
				
				
If Request.Form("btnSubmit") = "Save"  Then

								
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&Request.Form("txtAgendaDate")&"' ", oConn, 1, 3

				Do While not objRS1.EOF
								
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE ProposedCommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PatientName = '"& Cstr(newstr(Request.Form("txtPatientName"&objRS1("PConfID"))))&"'"
					strSQL = strSQL & ", PatientStatus = '"& Cstr(Request.Form("txtPatientStatus"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", Nurse = '"& Cstr(Request.Form("txtNurse"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", HepAdvocate = '"& Cstr(Request.Form("txtHepAdvocate"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", HCC = '"& Cstr(Request.Form("txtHCC"&objRS1("PConfID")))&"'"	
					If Len(Request.Form("txtMELDScore"&objRS1("PConfID")))>0 then			
					strSQL = strSQL & ", MELDScore = '"& Cstr(Request.Form("txtMELDScore"&objRS1("PConfID")))&"'"				
					Else
					strSQL = strSQL & ", MELDScore = Null "				
					End If
					
					If Len(Request.Form("txtMELDDate"&objRS1("PConfID")))>0 then			
					strSQL = strSQL & ", MELDDate = '"& Cstr(Request.Form("txtMELDDate"&objRS1("PConfID")))&"'"				
					Else
					strSQL = strSQL & ", MELDDate = Null "				
					End If
					strSQL = strSQL & ", ABO = '"& Cstr(Request.Form("txtABO"&objRS1("PConfID")))&"'"				
					strSQL = strSQL & ", HospitalNum = '"& Cstr(Request.Form("txtHospitalNum"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", SocialWorker = '"& Cstr(Request.Form("txtSocialWorker"&objRS1("PConfID")))&"'"
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"&objRS1("PConfID"))))&"'"
                    strSQL = strSQL & ", Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS1("PConfID"))))&"'"
                    
                    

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
				   
				   
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and Organ='Liver' order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                 
                    						
						'get Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                        valMELDNa=""
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                   
					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20   " , oConn, 1, 3
					
		sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(objRS("maxlabdate"))="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = objRS("maxlabdate")
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult)  then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        If valMELD>11 and Len(valNa)>0 then
					        valMeldNa = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					else
        					valMeldNa=valMeld
        					End If
                        
                        End If
                        
						
					
                  
                    
                                 strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum, PresentationType  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Liver',  '" &Cstr(objRS1("HospitalNum"))&"' ,'Formal' "
                                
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
					            
					            If Len(objRS1("SocialWorker"))>0 then
					            strInsert = strInsert & ", SocialWorker"
					            strValues = strValues &", '" & Cstr(objRS1("SocialWorker"))&"' "
					            End If
					            
					            If Len(objRS1("Name"))>0 then
					            strInsert = strInsert & ", HepAdvocate"
					            strValues = strValues &", '" & Cstr(objRS1("Name"))&"' "
					            End If
					            
					            If Len(valMELDNa)>0 then
					            strInsert = strInsert & ", MELDScore"
					            strValues = strValues &", '" & Cstr(valMELDNa)&"' "
					            End If
					            
					            If Len(valMELDDate)>0 then
					            strInsert = strInsert & ", MELDDate"
					            strValues = strValues &", '" & Cstr(valMELDDate)&"' "
					            End If
					            
					            If Len(objRS1("ABO"))>0 then
					            strInsert = strInsert & ", ABO"
					            strValues = strValues &", '" & Cstr(objRS1("ABO"))&"' "
					            End If
					            
					            If Len(objRS1("PrimDx"))>0 then
					            if Left(objRS1("PrimDx"),4)= "4400" or  Left(objRS1("PrimDx"),4)="4401" or Left(objRS1("PrimDx"),4)="4403" or Left(objRS1("SecDx"),4)= "4400" or  Left(objRS1("SecDx"),4)="4401" or Left(objRS1("SecDx"),4)="4403" then
					             strInsert = strInsert & ", HCC"
					            strValues = strValues &", 'Yes' "
					            ENd If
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
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
                    
				
				       
				
				End if
		
		
		
		
		If len(Request.Form("txtNewIPHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtNewIPHospitalNum"))=7 then
				   MRN = Request.Form("txtNewIPHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtNewIPHospitalNum"),7)
				   End If
				   
				   
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and Organ='Liver' order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                 
                    Set objRS3 =  Server.CreateObject("ADODB.Recordset")
				   objRS3.Open "Select * from WaitList where ReferralID = '"&CStr(objRS1("ReferralID"))&"' order by StartDate desc", oConn, 1, 3
                    	
		

                                 strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum, PresentationType  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Liver',  '" &Cstr(objRS1("HospitalNum"))&"' ,'Inpatient' "
                                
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
					            
					            If Len(objRS1("SocialWorker"))>0 then
					            strInsert = strInsert & ", SocialWorker"
					            strValues = strValues &", '" & Cstr(objRS1("SocialWorker"))&"' "
					            End If
					            
					            If Len(objRS1("Name"))>0 then
					            strInsert = strInsert & ", HepAdvocate"
					            strValues = strValues &", '" & Cstr(objRS1("Name"))&"' "
					            End If
					            
					            If not objRS3.EOF then
					            strInsert = strInsert & ", MELDScore"
					            strValues = strValues &", '" & Cstr(objRS3("MeldScore"))&"' "
					            End If
					            
					             If not objRS3.EOF then
					            strInsert = strInsert & ", MELDDate"
					            strValues = strValues &", '" & Cstr(objRS3("StartDate"))&"' "
					            End If
					            
					            If Len(objRS1("ABO"))>0 then
					            strInsert = strInsert & ", ABO"
					            strValues = strValues &", '" & Cstr(objRS1("ABO"))&"' "
					            End If
					            
					            If Len(objRS1("PrimDx"))>0 then
					            if Left(objRS1("PrimDx"),4)= "4400" or  Left(objRS1("PrimDx"),4)="4401" or Left(objRS1("PrimDx"),4)="4403" or Left(objRS1("SecDx"),4)= "4400" or  Left(objRS1("SecDx"),4)="4401" or Left(objRS1("SecDx"),4)="4403" then
					             strInsert = strInsert & ", HCC"
					            strValues = strValues &", 'Yes' "
					            ENd If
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
						        
						        objRS3.Close
			    	            Set objRS3 = Nothing
						        
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
                    
				
				       
				
				End if
				
				If len(Request.Form("txtNewDiscHospitalNum"))>0 then 
				    
				   
				   If Len(Request.Form("txtNewDiscHospitalNum"))=7 then
				   MRN = Request.Form("txtNewDiscHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtNewDiscHospitalNum"),7)
				   End If
				   
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qWorkupCommittee where MRN = '"&MRN&"' and Organ='Liver' order by ReferralDate desc", oConn, 1, 3
                    
                    If not objRS1.EOF then
                 
                    						
						'get Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                        valMELDNa=""
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                   
					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20   " , oConn, 1, 3
					
		sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(objRS("maxlabdate"))="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = objRS("maxlabdate")
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult)  then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        If valMELD>11 and Len(valNa)>0 then
					        valMeldNa = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					else
        					valMeldNa=valMeld
        					End If
                        
                        End If
					
                    
                                 strInsert = "INSERT INTO ProposedCommitteeConf (PatientID,  CommitteeDate, Organ, HospitalNum, PresentationType  "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtAgendaDate"))&"', 'Liver',  '" &Cstr(objRS1("HospitalNum"))&"' ,'Discussion' "
                                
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
					            
					            If Len(objRS1("SocialWorker"))>0 then
					            strInsert = strInsert & ", SocialWorker"
					            strValues = strValues &", '" & Cstr(objRS1("SocialWorker"))&"' "
					            End If
					            
					            If Len(objRS1("Name"))>0 then
					            strInsert = strInsert & ", HepAdvocate"
					            strValues = strValues &", '" & Cstr(objRS1("Name"))&"' "
					            End If
					            
					            If Len(objRS1("ABO"))>0 then
					            strInsert = strInsert & ", ABO"
					            strValues = strValues &", '" & Cstr(objRS1("ABO"))&"' " 
					            End If
					            
					            If Len(valMELDNa)>0 then
					            strInsert = strInsert & ", MELDScore"
					            strValues = strValues &", '" & Cstr(valMELDNa)&"' "
					            End If
					            
					            If Len(valMELDDate)>0 then
					            strInsert = strInsert & ", MELDDate"
					            strValues = strValues &", '" & Cstr(valMELDDate)&"' "
					            End If
					            
					            If Len(objRS1("PrimDx"))>0 then
					            if Left(objRS1("PrimDx"),4)= "4400" or  Left(objRS1("PrimDx"),4)="4401" or Left(objRS1("PrimDx"),4)="4403" or Left(objRS1("SecDx"),4)= "4400" or  Left(objRS1("SecDx"),4)="4401" or Left(objRS1("SecDx"),4)="4403" then
					             strInsert = strInsert & ", HCC"
					            strValues = strValues &", 'Yes' "
					            ENd If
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
						        
					Elseif len(Request.Form("txtNewDiscPatientName"))>0 then
					
					             strInsert = "INSERT INTO ProposedCommitteeConf ( CommitteeDate, Organ, HospitalNum, PresentationType  "
						        strValues = "Values ('" & Cstr(Request.Form("txtAgendaDate"))&"', 'Liver',  '" &Cstr(Request.Form("txtNewDiscHospitalNum"))&"' ,'Discussion' "
                                                               
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDiscPatientName")))&"' "
					            
					            
					                                           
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
					
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    objRS1.Close
			    	Set objRS1 = Nothing
			    	
			  Elseif len(Request.Form("txtNewDiscPatientName"))>0 then  
				
				                strInsert = "INSERT INTO ProposedCommitteeConf ( CommitteeDate, Organ,  PresentationType  "
						        strValues = "Values ('" & Cstr(Request.Form("txtAgendaDate"))&"', 'Liver' ,'Discussion' "
                                                               
					            
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewDiscPatientName")))&"' "
					            
					            
					                                           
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
				
				End if

				
				End If
				    
				   
				   
				    if len(Request.Form("txtCommitteeDate"))>0 then 
				        AgendaDate = Request.Form("txtCommitteeDate")
				    elseif Len(Request.Form("txtAgendaDate"))>0 then
				        AgendaDate = Request.Form("txtAgendaDate")
				    else
    				   	 AgendaDate = Request.QueryString ("Conf")
					end if%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Agenda for Committee Conference</b></font></td>
					</tr>
					</table>
					
							
                    <form action="ProposedLAgenda.asp" method=post name=frmDisplay>
					<h2>Liver Transplant Meeting Date:  
							
							<input type="hidden" name="Action" value="SelectDate">
							<input type=text name=txtCommitteeDate onBlur="validate_date(this,'Committee Date')"   size=10 value="<%=AgendaDate%>" > 
							<input type=submit name=btnSubmit value="Go">
							<input type="hidden" name="txtAgendaDate" value="<%=AgendaDate%>">			
                    <br />
                    <br />
                    <%if len(AgendaDate)>0  then%>
                    
                    
                    <%If FullAccess then%>
                        <center> <input type=submit name="btnSubmit" value="Save"><br /></center>
                         <%end if%>
						
						
						
						<b>Formal Presentations</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">HCC/MELD</td>
						<td bgcolor="#dbdbdb" align="center">MELD</td>
						<td bgcolor="#dbdbdb" align="center">Lab Date</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">Note</td>
						<td bgcolor="#dbdbdb" align="center">Discussion/Outcome</td>
						
						</tr>
						<TR>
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
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Formal' and PatientStatus<>'Social Work Only'  ORDER BY PatientStatus desc,Nurse, MELDScore desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						
						Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select ReferralID from Workup where Organ = 'Liver' and PatientID = '"&objRS("PatientID")&"' order by ReferralDate desc ", oConn, 1, 3
                    
                        lastLReferralID = objRS1("ReferralID")    
				 
				            objRS1.Close
				            Set objRS1=Nothing%>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<TD align="center"><a target="Agenda" href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=replace(objRS("HospitalNum"),"-","")%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=objRS("PatientID")%>&Referral=<%=lastLReferralID%>>U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSocialWorker<%=objRS("PConfID")%>  size=15 value="<%=objRS("SocialWorker")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHepAdvocate<%=objRS("PConfID")%>  size=15 value="<%=objRS("HepAdvocate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHCC<%=objRS("PConfID")%>  size=5 value="<%=objRS("HCC")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtMELDScore<%=objRS("PConfID")%>  size=5 value="<%=objRS("MELDScore")%>" > &nbsp; </TD>
						<TD align="center"><input type=text onBlur="validate_date(this,'Meld Date')"  name=txtMELDDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("MELDDate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtABO<%=objRS("PConfID")%>  size=5 value="<%=objRS("ABO")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                        <%if Len(objRS("OutcomeAuthBy"))>0 then %>
                          <TD align="center">
                        <input type="hidden" name=txtOutcome<%=objRS("PConfID")%> value="<%=objRS("Outcome")%>">
                        <%=Replace(objRS("Outcome"),vbCrLf,"<BR>")%><i><br>by:<%=objRS("OutcomeAuthBy")&" "&FormatDateTime(objRS("OutcomeAuthDate"),2)%></i></TD>
                        <%else %>
						<TD align="center"><textarea rows=10 cols=40 name=txtOutcome<%=objRS("PConfID")%> ><%=objRS("Outcome")%></textarea>
                        <%if Len(objRS("Outcome"))>0 then %>
                        <br /><input type=submit name="btnSubmit<%=objRS("PConfID")%>" value="Authenticate"></TD>
						<%end if %>
						<%end if %>
						</TR>
							<%objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
					   
					   
					   <%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Formal' and PatientStatus='Social Work Only'  ORDER BY PatientStatus desc,Nurse, MELDScore desc "


						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						
						Do While not objRS.EOF
						
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select ReferralID from Workup where Organ = 'Liver' and PatientID = '"&objRS("PatientID")&"' order by ReferralDate desc ", oConn, 1, 3
                    
                        lastLReferralID = objRS1("ReferralID")    
				 
				            objRS1.Close
				            Set objRS1=Nothing%>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<TD align="center"><a target="Agenda" href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=replace(objRS("HospitalNum"),"-","")%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=objRS("PatientID")%>&Referral=<%=lastLReferralID%>>U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSocialWorker<%=objRS("PConfID")%>  size=15 value="<%=objRS("SocialWorker")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHepAdvocate<%=objRS("PConfID")%>  size=15 value="<%=objRS("HepAdvocate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHCC<%=objRS("PConfID")%>  size=5 value="<%=objRS("HCC")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtMELDScore<%=objRS("PConfID")%>  size=5 value="<%=objRS("MELDScore")%>" > &nbsp; </TD>
						<TD align="center"><input type=text onBlur="validate_date(this,'Meld Date')"  name=txtMELDDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("MELDDate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtABO<%=objRS("PConfID")%>  size=5 value="<%=objRS("ABO")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                        <%if Len(objRS("OutcomeAuthBy"))>0 then %>
                          <TD align="center">
                        <input type="hidden" name=txtOutcome<%=objRS("PConfID")%> value="<%=objRS("Outcome")%>">
                        <%=Replace(objRS("Outcome"),vbCrLf,"<BR>")%><i><br>by:<%=objRS("OutcomeAuthBy")&" "&FormatDateTime(objRS("OutcomeAuthDate"),2)%></i></TD>
                        <%else %>
						<TD align="center"><textarea rows=10 cols=40 name=txtOutcome<%=objRS("PConfID")%> ><%=objRS("Outcome")%></textarea>
                        <%if Len(objRS("Outcome"))>0 then %>
                        <br /><input type=submit name="btnSubmit<%=objRS("PConfID")%>" value="Authenticate"></TD>
						<%end if %>
						<%end if %>
						</TR>
							<%objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>

						
						
					</table>
						<br />
						<%If FullAccess then%>
                        <center> <input type=submit name="btnSubmit" value="Save"><br /></center>
                         <%end if%>

						
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Discussion' ORDER BY Nurse, MELDScore desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>
                        
                        <br /><b>Follow-up Discussions</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">Patient </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">HCC/MELD</td>
						<td bgcolor="#dbdbdb" align="center">MELD</td>
						<td bgcolor="#dbdbdb" align="center">Lab Date</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">Note</td>
						<td bgcolor="#dbdbdb" align="center">Discussion/Outcome</td>
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtNewDiscHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center"><input type=text name=txtNewDiscPatientName size="15" maxsize="50" > </TD>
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
				        objRS1.Open "Select ReferralID from Workup where Organ = 'Liver' and PatientID = '"&objRS("PatientID")&"' order by ReferralDate desc ", oConn, 1, 3
                    
                        lastLReferralID = objRS1("ReferralID")    
				 
				            objRS1.Close
				            Set objRS1=Nothing%>
						
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<%If Len(objRS("PatientID"))>0 then %>
						<TD align="center"><a target="Agenda" href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=replace(objRS("HospitalNum"),"-","")%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=objRS("PatientID")%>&Referral=<%=lastLReferralID%>>U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="center"><%=objRS("PatientName")%> &nbsp; </TD>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<%else %>
						<TD align="center"><input type=text name=txtHospitalNum<%=objRS("PConfID")%>  size=7 value="<%=objRS("HospitalNum")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtPatientName<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientName")%>" ></TD>
						<%end if %>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSocialWorker<%=objRS("PConfID")%>  size=15 value="<%=objRS("SocialWorker")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHepAdvocate<%=objRS("PConfID")%>  size=15 value="<%=objRS("HepAdvocate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHCC<%=objRS("PConfID")%>  size=5 value="<%=objRS("HCC")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtMELDScore<%=objRS("PConfID")%>  size=5 value="<%=objRS("MELDScore")%>" > &nbsp; </TD>
						<TD align="center"><input type=text onBlur="validate_date(this,'Meld Date')"  name=txtMELDDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("MELDDate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtABO<%=objRS("PConfID")%>  size=5 value="<%=objRS("ABO")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                        <%if Len(objRS("OutcomeAuthBy"))>0 then %>
                          <TD align="center">
                        <input type="hidden" name=txtOutcome<%=objRS("PConfID")%> value="<%=objRS("Outcome")%>">
                        <%=Replace(objRS("Outcome"),vbCrLf,"<BR>")%><i><br>by:<%=objRS("OutcomeAuthBy")&" "&FormatDateTime(objRS("OutcomeAuthDate"),2)%></i></TD>
                        <%else %>
						<TD align="center"><textarea rows=10 cols=40 name=txtOutcome<%=objRS("PConfID")%> ><%=objRS("Outcome")%></textarea>
                         <%if Len(objRS("Outcome"))>0 then %>
                        <br /><input type=submit name="btnSubmit<%=objRS("PConfID")%>" value="Authenticate"></TD>
						<%end if %>
						<%end if %></TR>
							<%objRS.MoveNext
						
						Loop%>
						</table>
						
						
					
					
					<%objRS.Close
					Set objRS = Nothing%>
					<br />
					
					<%If FullAccess then%>
                         <center><input type=submit name="btnSubmit" value="Save"><br /></center>
                         <%end if%>
					<br>
					
					<% Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and CommitteeDate = '"&AgendaDate&"' and PresentationType = 'Inpatient' ORDER BY Nurse, MELDScore desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3 %>

                        <b>Current Inpatient List</b>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">Status</td>
						<td bgcolor="#dbdbdb" align="center">RN</td>
						<td bgcolor="#dbdbdb" align="center">SW</td>
						<td bgcolor="#dbdbdb" align="center">Hepatologist</td>
						<td bgcolor="#dbdbdb" align="center">HCC/MELD</td>
						<td bgcolor="#dbdbdb" align="center">MELD</td>
						<td bgcolor="#dbdbdb" align="center">Lab Date</td>
						<td bgcolor="#dbdbdb" align="center">ABO</td>
						<td bgcolor="#dbdbdb" align="center">Note</td>
						
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtNewIPHospitalNum  size="7" maxsize="8" > </TD>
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
				        objRS1.Open "Select ReferralID from Workup where Organ = 'Liver' and PatientID = '"&objRS("PatientID")&"' order by ReferralDate desc ", oConn, 1, 3
                    
                        lastLReferralID = objRS1("ReferralID")    
				 
				            objRS1.Close
				            Set objRS1=Nothing

						%>
						<input type="hidden" name=txtHospitalNum<%=objRS("PConfID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("PConfID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("PConfID")%>" value=1 ></td>
						<TD align="center"><a target="Agenda" href=<%=Session("max2Url")%>default.aspx?tab=pretx&MRN=U<%=replace(objRS("HospitalNum"),"-","")%>&page=vbs/pre-tx/preTxOutcome.asp&ID=<%=objRS("PatientID")%>&Referral=<%=lastLReferralID%>>U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><input type=text name=txtPatientStatus<%=objRS("PConfID")%>  size=15 value="<%=objRS("PatientStatus")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtNurse<%=objRS("PConfID")%>  size=15 value="<%=objRS("Nurse")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtSocialWorker<%=objRS("PConfID")%>  size=15 value="<%=objRS("SocialWorker")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHepAdvocate<%=objRS("PConfID")%>  size=15 value="<%=objRS("HepAdvocate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtHCC<%=objRS("PConfID")%>  size=5 value="<%=objRS("HCC")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtMELDScore<%=objRS("PConfID")%>  size=5 value="<%=objRS("MELDScore")%>" > &nbsp; </TD>
						<TD align="center"><input type=text onBlur="validate_date(this,'Meld Date')"  name=txtMELDDate<%=objRS("PConfID")%>  size=10 value="<%=objRS("MELDDate")%>" > &nbsp; </TD>
						<TD align="center"><input type=text name=txtABO<%=objRS("PConfID")%>  size=5 value="<%=objRS("ABO")%>" > &nbsp; </TD>
						<TD align="center"><textarea rows=3 cols=20 name=txtCommComments<%=objRS("PConfID")%> ><%=objRS("CommComments")%></textarea></TD>
                       </TR>
							<%objRS.MoveNext
						
						Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						<br />
						<%If FullAccess then%>
                        <center> <input type=submit name="btnSubmit" value="Save"><br /></center>
                         <%end if%>
					</form>
					<br />
					<table border="0" cellpadding="0" cellspacing="0" width="100%">

					<tr>
					
					<td width="25%" ><form target="report" action="ProposedLAgendaPreview.asp" method=post name=frmDisplay>
								<input type="hidden" name=txtCommitteeDate value="<%=AgendaDate%>">
								<input type=submit name=btnSubmit value="Printable Report"></form></td>
					
					</tr>
					</table>

                <%End If
                    objRSNC.Close
		             Set objRSNC = Nothing
                    UserRS.Close
					Set UserRS=Nothing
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
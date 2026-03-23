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
		
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim strSQL5
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim objCmd
					Dim oConn
					Dim oRSA
					Dim oRS1
					Dim sqltextA
					Dim oRS
					Dim oRS2
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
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
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


									
										
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
									
					
					
					
			If Request.Form("Action") = "Update" Then
			
			       			
			        'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE TxKClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) &"' "
					strSQL = strSQL & ", CrossMatch = '"& Cstr(newstr(Request.Form("txtCrossMatch"))) & "'"
					strSQL = strSQL & ", OtherDonorData = '"& Cstr(newstr(Request.Form("txtOtherDonorData"))) & "'"
					If Request.Form("txtDeathWithFunct") = 1 Then
					strSQL = strSQL & ", DeathWithFunct = 1 "
					Elseif Request.Form("txtDeathWithFunct") = 0 Then
					strSQL = strSQL & ", DeathWithFunct = 0 "
					End If
					If Request.Form("txtDesensitization") = 1 Then
					strSQL = strSQL & ", Desensitization = 1 "
					Elseif Request.Form("txtDesensitization") = 0 Then
					strSQL = strSQL & ", Desensitization = 0 "
					End If
					
					strSQL = strSQL & ", CrossMatchInfo = '"& Cstr(newstr(Request.Form("txtCrossMatchInfo"))) & "'"
					strSQL = strSQL & ", DesensitizationInfo = '"& Cstr(newstr(Request.Form("txtDesensitizationInfo"))) & "'"
					strSQL = strSQL & ", Comorbidity = '"& Cstr(newstr(Request.Form("txtComorbidity"))) & "'"
					strSQL = strSQL & ", TxDiabetes = '"& Cstr(newstr(Request.Form("txtTxDiabetes"))) & "'"
					strSQL = strSQL & ", TxHTN = '"& Cstr(newstr(Request.Form("txtTxHTN"))) & "'"
					strSQL = strSQL & ", TxVascDz = '"& Cstr(newstr(Request.Form("txtTxVascDz"))) & "'"
					strSQL = strSQL & ", Obesity = '"& Cstr(newstr(Request.Form("txtObesity"))) & "'"
					strSQL = strSQL & ", Anticoagulation = '"& Cstr(newstr(Request.Form("txtAnticoagulation"))) & "'"
					strSQL = strSQL & ", TechIssues = '"& Cstr(newstr(Request.Form("txtTechIssues"))) & "'"
					strSQL = strSQL & ", ReOperation = '"& Cstr(newstr(Request.Form("txtReOperation"))) & "'"
					strSQL = strSQL & ", PostOpEvents = '"& Cstr(newstr(Request.Form("txtPostOpEvents"))) & "'"
					strSQL = strSQL & ", InfectionIssues = '"& Cstr(newstr(Request.Form("txtInfectionIssues"))) & "'"
					strSQL = strSQL & ", SocialIssues = '"& Cstr(newstr(Request.Form("txtSocialIssues"))) & "'"
					strSQL = strSQL & ", OtherIssues = '"& Cstr(newstr(Request.Form("txtOtherIssues"))) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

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
	

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportKPOp"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDTx"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					
					%>
					
					<%if Len(Request.QueryString ("Event"))>0 then %>	
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Kidney Transplant - Clinical Event Review Form</font></td>
						<td align="right"></td>
					</tr>
					</table>
					<%else %>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Kidney Graft Loss/Death Review Form</font></td>
						<td align="right"></td>
					</tr>
					</table>
					<%end if %>
					
						<hr color="#191995">
				
					
						
					<form action=KTxEventReviewFormNew.asp?Tx=<%=Request.QueryString ("Tx")%>&Event=<%=Request.QueryString ("Event")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<input type=hidden name=txtPatientID value=<%=objRS("PatientID") %>>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>Date of Tx: <%=objRS("TxDate")%></td>
							<td colspan="2">Date of Incident:</td>
							<td>Date of Review:</td>
							<td colspan="2"></td> 
								
						</tr>
						<tr><td colspan="6"><hr /></td></tr>
						<tr>
							<td>NAME: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></font> </td>
							<td>U#: <%=objRS("HospitalNum")%></td>
							<td>DOB: <%=objRS("DOB")%></td>
							<td>AGE: <%=objRS("RecipientAge")%></td>
							<td>Wt: <%=objRS("TxWeight")%>kg.</td>
							<td>BMI: <%if len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.write Round(objRS("TxWeight")/objRS("TxHeight")/objRS("TxHeight")*10000,1)%></td>
						</tr>
						<tr><td colspan="6"><hr /></td></tr>
						<tr><td colspan="6">Diagnosis Necessitating Transplant:</td></tr>
						<tr><td colspan="6">Autopsy: <input type=checkbox name="" value=1 >Yes <input type=checkbox name="" value=1 >No</td></tr>
						<tr><td colspan="6">Pathology: <input type=checkbox name="" value=1 >Yes <input type=checkbox name="" value=1 >No</td></tr>
						<tr><td colspan="6"><hr /></td></tr>
						<tr><td colspan="6">Event for Presentation: <input type=checkbox name="" value=1 >Death, casue of death: ______________________ <input type=checkbox name="" value=1 >Gaft Failure <input type=checkbox name="" value=1 >Re-Transplant <input type=checkbox name="" value=1 >Process</td></tr>
						<tr><td colspan="6">At risk for Graft Loss due to: <input type=checkbox name="" value=1 >Medication Non Adherence <input type=checkbox name="" value=1 >Non Adherence<input type=checkbox name="" value=1 >Worsening lab values <input type=checkbox name="" value=1 >Infection </td></tr>
						
						</table>
						
						<hr />
                    <table border=1 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td bgcolor="#dbdbdb" width="50%">Evaluation and Patient Selection</td>
                        <td bgcolor="#dbdbdb" width="50%">Transplant Procedure (Operative)</td>
                    </tr>
                    <tr>
                        <td ><input type=checkbox name="" value=1 >Diabetes pre-tx
                            <br><input type=checkbox name="" value=1 >Obesity BMI>35
                            <br><input type=checkbox name="" value=1 >Prior Transplant
                            <br><input type=checkbox name="" value=1 >Age greater than 65
                            <br><input type=checkbox name="" value=1 >PRA > 80%
                            <br><input type=checkbox name="" value=1 >Hypercoagulable state
                            <br><input type=checkbox name="" value=1 >Functional status/Deconditioned/Frailty
                            <br><input type=checkbox name="" value=1 >Diagnosis high risk
                            <br><input type=checkbox name="" value=1 >Time on waitlist, listed date: _______
                            <br><input type=checkbox name="" value=1 >Time on dialysis, start date: _______
                            <br><input type=checkbox name="" value=1 >Heart disease/RV dysfunction
                            <br><input type=checkbox name="" value=1 >Extensive vascular disease
                            <br><input type=checkbox name="" value=1 >Psychiatric concerns 
                            <br><input type=checkbox name="" value=1 >Prior malignancy
                            <br><input type=checkbox name="" value=1 >Prior non-compliance/adherence
                            <br><input type=checkbox name="" value=1 >Infection pre-transplant: <input type=checkbox name="" value=1 >Fungal <input type=checkbox name="" value=1 >Bacterial <input type=checkbox name="" value=1 >Viral
                            <br />Other: __________________________________
                            <br />
                            <br />_______________________________________
                            <br />
                            <br />_______________________________________
                        </td>
                        <td><input type=checkbox name="" value=1 >Technical event
                            <br><input type=checkbox name="" value=1 >Intraoperative bleeding
                            <br><input type=checkbox name="" value=1 >Intraoperative hypotension
                            <br><input type=checkbox name="" value=1 >Intraoperative MI
                            <br><input type=checkbox name="" value=1 >Delay in treatment
                            <table border=1 cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td bgcolor="#dbdbdb" width="50%">Immediate Perioperative (Hospital LOS)</td>
                                </tr>
                            </table>
                            <br><input type=checkbox name="" value=1 >Post-op bleeding/Coagulopathy
                            <br><input type=checkbox name="" value=1 >Monitoring/Care management
                            <br><input type=checkbox name="" value=1 >Delay in treatment: <input type=checkbox name="" value=1 >Personnel <input type=checkbox name="" value=1 >Procedure <input type=checkbox name="" value=1 >Equipment
                            <br><input type=checkbox name="" value=1 >Hypotensive event
                            <br><input type=checkbox name="" value=1 >Post tx dialysis
                            <br><input type=checkbox name="" value=1 >Post-op MI
                            <br><input type=checkbox name="" value=1 >Heart failure
                            <br><input type=checkbox name="" value=1 >Primary graft failure
                            <br><input type=checkbox name="" value=1 >DGF
                            <br><input type=checkbox name="" value=1 >Liver dysfunction
                            <br><input type=checkbox name="" value=1 >GI bleed
                            <br><input type=checkbox name="" value=1 >Gastroparesis
                            <br><input type=checkbox name="" value=1 >Volume overload
                            <br><input type=checkbox name="" value=1 >DVT/PE
                            <br><input type=checkbox name="" value=1 >CVA/Stroke
                            <br><input type=checkbox name="" value=1 >Infection/Sepsis: <input type=checkbox name="" value=1 >Fungal <input type=checkbox name="" value=1 >Bacterial <input type=checkbox name="" value=1 >Viral
                            <br><input type=checkbox name="" value=1 >Extended ICU
                            <br><input type=checkbox name="" value=1 >Rejection: <input type=checkbox name="" value=1 >Acute AMR <input type=checkbox name="" value=1 >Acute ACR 
                        
                        </td>
                    </tr>
                    <tr><td bgcolor="#dbdbdb" width="50%">Status at Transplant</td>
                        <td bgcolor="#dbdbdb" width="50%">Long Term Post-Tx (After initial discharge)</td>
                    </tr>
                    <tr>
                        <td><input type=checkbox name="" value=1 >Functional status/Deconditioned
                            <br><input type=checkbox name="" value=1 >Hospitalized including ICU
                            <br><input type=checkbox name="" value=1 >EPTS _____ KDPI _____
                            <br><input type=checkbox name="" value=1 >Active/Recent infection (< 2 weeks)
                            <br><input type=checkbox name="" value=1 >Recent surgical procedure (< 1 month)
                            <table border=1 cellpadding="0" cellspacing="0" width="100%">
                                <tr>
                                    <td bgcolor="#dbdbdb" width="50%">Donor Selection</td>
                                </tr>
                            </table>
                            <br><input type=checkbox name="" value=1 >Deceased donor: <input type=checkbox name="" value=1 >DCD <input type=checkbox name="" value=1 >Brain death
                            <br><input type=checkbox name="" value=1 >CDC High Risk
                            <br><input type=checkbox name="" value=1 >Living donor
                            <br><input type=checkbox name="" value=1 >Donor age > 50
                            <br><input type=checkbox name="" value=1 >Pulmonary emboli
                            <br><input type=checkbox name="" value=1 >Warm Ischemic Time Hrs:_____
                            <br><input type=checkbox name="" value=1 >Cold Ischemic Time Hrs:_____
                            <br><input type=checkbox name="" value=1 >HLA incompatible
                            <br><input type=checkbox name="" value=1 >ABO incompatible
                        </td>
                         <td ><input type=checkbox name="" value=1 >Infection/Sepsis: <input type=checkbox name="" value=1 >Fungal <input type=checkbox name="" value=1 >Bacterial <input type=checkbox name="" value=1 >Viral
                            <br><input type=checkbox name="" value=1 >Immunosuppression protocol deviation: <input type=checkbox name="" value=1 >generic vs brand <input type=checkbox name="" value=1 >FK to CNI
                            <br><input type=checkbox name="" value=1 >Medication management (except immunosuppression)
                            <br><input type=checkbox name="" value=1 >Rejection: <input type=checkbox name="" value=1 >Acute AMR <input type=checkbox name="" value=1 >Acute ACR  <input type=checkbox name="" value=1 >Chronic
                            <br><input type=checkbox name="" value=1 >Delay in treatment/Care management
                            <br><input type=checkbox name="" value=1 >Cardiac: Arrhythmia, MI, Heart failure
                            <br><input type=checkbox name="" value=1 >Graft failure
                            <br><input type=checkbox name="" value=1 >Cancer
                            <br><input type=checkbox name="" value=1 >Pulmonary failure/Vent dependent
                            <br><input type=checkbox name="" value=1 >Liver failure/dysfunction
                            <br><input type=checkbox name="" value=1 >GI bleed
                            <br><input type=checkbox name="" value=1 >Failure to thrive
                            <br><input type=checkbox name="" value=1 >DVT/PE
                            <br><input type=checkbox name="" value=1 >CVA/Stroke
                            <br><input type=checkbox name="" value=1 >Pysch/Socail/Financial
                            <br><input type=checkbox name="" value=1 >Noncompliance/Adherence
                        </td>
                    </tr>
                    </table>
                    <table border=0 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td>                
                         <%If not FullAccess then%>
								<br /><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
				         <%End If%>
				    </td>  
				    <td align="right">Last Updated: <%=objRS("LastChange")%></td>
				     </tr>
                    </table>
                    <br /><br />
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Kidney Transplant - Clinical Event Review Form </font></td>
						<td align="right"></td>
					</tr>
					<tr>
						<td><p><font face="Arial Black" color="#191995" >SUMMARY (post review) </font></td>
						<td align="right"></td>
					</tr>
					</table>
					<br />
					<br />Cause of death/graft loss/event: _______________________________________________________
					<br />
					<br />Contributing factors or additional diagnosis:
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />Indication: provider or staff would have done differently
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br><input type=checkbox name="" value=1 >Clinical care appropriate; followed protocol and policy
					<br />
					<br><input type=checkbox name="" value=1 >Corrective Action Plan needed?
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />______________________________________________________________________________
					<br />
					<br />
					
                    <table border=0 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td>                
                         <%If not FullAccess then%>
								<br /><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
				         <%End If%>
				    </td>  
				    
				    
				    
				    
				    
                    <td align="right">Last Updated: <%=objRS("LastChange")%></td>
                    
                    </form>
                    </tr>
                    </table>
                    
				<%	'Close and dereference database objects
                    UserRS.Close
					Set UserRS=Nothing
					UserRS1.Close
					Set UserRS1=Nothing
					
					

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					
		
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>


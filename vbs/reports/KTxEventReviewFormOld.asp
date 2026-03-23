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
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Kidney Clinical Event Review Form</font></td>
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
				
					
						
					<form action=KTxEventReviewForm.asp?Tx=<%=Request.QueryString ("Tx")%>&Event=<%=Request.QueryString ("Event")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<input type=hidden name=txtPatientID value=<%=objRS("PatientID") %>>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>NAME: <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></font> </td>
							<td>U#: <%=objRS("HospitalNum")%></td>
							<td>DOB: <%=objRS("DOB")%></td>
							<td>AGE: <%=objRS("RecipientAge")%></td>
							<td>Wt: <%=objRS("TxWeight")%>kg.</td>
							<td>BMI: <%if len(objRS("TxWeight"))>0 and Len(objRS("TxHeight"))>0 then response.write Round(objRS("TxWeight")/objRS("TxHeight")/objRS("TxHeight")*10000,1)%></td>
						</tr>
						
						<tr><td><br /></td></tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * From Waitlist Where ReferralID='"&objRS("ReferralID")&"' order by startdate" , oConn, 1, 3%>
						<tr><td>Date Listed: <%=objRS1("StartDate")%></td></tr>
						<%objRS1.Close
						Set objRS1 = Nothing %>
						<tr><td><br /></td></tr>
						<tr>
							<td>Date of Tx: <%=objRS("TxDate")%></td>
							<td>Date of Loss: <%=objRS("Failure")%></td>
							<td>Date of Death: <%=objRS("DeathDate")%></td>
							<td colspan="3">Death with Function:
							    <input type=radio name=txtDeathWithFunct value=1 <% If objRS("DeathWithFunct") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDeathWithFunct value=0 <% If not objRS("DeathWithFunct") Then Response.Write "CHECKED"%>> No </td> 
								
						</tr>
						<%if Len(Request.QueryString ("Event"))>0 then 
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * From Events Where EventID='"&Request.QueryString ("Event")&"' " , oConn, 1, 3%>
						<tr>
							<td>Date of Event: <%=objRS1("EventDate")%></td>
							<td colspan="5">Event: <%=objRS1("Area")&" - "&objRS1("Type") &" - "&objRS1("OtherType")&" - "&objRS1("Treatment")&" "&objRS1("OtherTreatment")%></td>
							
						</tr>
						<% objRS1.Close
						Set objRS1 = Nothing
						
						end if %>
						<tr><td><br /></td></tr>
						<tr>
						<td colspan="5" align="right">Prior Tx 
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From PreviousTX Where PatientID="&objRS("PatientID")&" and TxDate<= '"&objRS("TxDate")&"' order by TxDate" , oConn, 1, 3
                        
                    Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * From Transplants Where PatientID="&objRS("PatientID")&" and TxDate<= '"&objRS("TxDate")&"' and TxID <> '"&objRS("TxID")&"' order by TxDate" , oConn, 1, 3
                            
					If objRS1.EOF and objRS2.EOF then response.write ": 0"
					%>
                    
                    
							<%Do While Not objRS1.EOF%>
							<%=objRS1("TxDate")&": "& objRS1("Organ")&"; "%>
							<%objRS1.MoveNext

							Loop

							%>

						
                        <% If Not objRS2.EOF Then Response.Write" At UW:"%>
			
						<%Do While Not objRS2.EOF%>
							<%If Len(objRS2("LiverType"))>0 then Response.Write objRS2("TxDate")&": "& objRS2("LiverType")&" Liver; "%>
							<%If Len(objRS2("KidneyType"))>0 then Response.Write objRS2("TxDate")&": "& objRS2("KidneyType")&" Kidney; "%>
							<%If Len(objRS2("PancreasType"))>0 then Response.Write objRS2("TxDate")&": "& objRS2("PancreasType")&" Pancreas; "%>

						<%objRS2.MoveNext
						Loop					
						
						'Close and dereference database objects
					
							objRS1.Close
							Set objRS1 = Nothing
						objRS2.Close
						Set objRS2 = Nothing%>
						</td></tr>
						</table>
						
						<hr />
                    
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan ="4"><font size="+1"><b>Donor Data: </b></font></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr><td>Age: <%=objRS("KAge")%></td>
							<td>Cause of Death: <%=objRS("DonorDeath")&" "&objRS("DonorDeathOther")%></td>
							<td><%if objRS("BrainDeath") then response.write "DBD: Yes"%><%if objRS("Asystole") then response.write "DCD: Yes" else response.write "DCD: No"%><%if objRS("Asystole") then response.write "<br>DCD WIT: "&objRS("KDCDWarmIschemiaTime")&" Min" %></td>
							<td>KDPI: <%=objRS("KDPI")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr><td>Anatomy: <%=Left(objRS("KOpTechnique"),6)&" "&objRS("KidneyType") %></td>
							<td>Vessels: <%=objRS("ArteryAnatomy")&" arteries ; "&objRS("VeinAnatomy")&" veins; "&objRS("Ureter")&" ureters" %></td>
							<td colspan="2">Preservation: <%=objRS("Preservation")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr><td>Bx: <%If objRS("CadaverBx")="No Biopsy Done" or Len(objRS("CadaverBx"))=0 then response.write "No" else response.write "Yes; Glomerusclerosis: "&objRS("Glomerusclerosis")&" <br>Fibrosis: "&objRS("Fibrosis")&"; Arteriolosclerosis: "&objRS("Arteriolosclerosis") %></td>
							<td>High Risk: <%=objRS("KHighRiskDonorViral")%></td>
							<td>CIT:<%=objRS("KTotalColdIschemia")%></td>
							<td>WIT: <%=objRS("KWarmIschemiaTime")%>min</td>
						</tr>
						<tr><td><br /></td></tr>
						 <tr>
							<td colspan="4">
							
							Other:<br /><textarea name="txtOtherDonorData"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("OtherDonorData")%></textarea></td>
						</tr>
						</table>
						<hr />
                    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From UnacceptableAg Where ReferralID="&objRS("ReferralID")&" " , oConn, 1, 3%>
                    
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan ="3"><font size="+1"><b>Recipient Data: </b></font></td>
						</tr>
						<tr>
						    <td colspan="2">Diagnosis: <%=objRS("KPrimDx")&", "&objRS("KPrimDxSpecify")%><br /><%=objRS("PPrimDx")&" "&objRS("PPrimDxSpecify")%></td>
						    <td>Dialysis: <%= objRS("DialysisType")%></td>
						</tr>
						<tr><td>CPRA: <%=objRS("CPRA")%></td>
							<td>Unacceptables Ag: <%if len(objRS("WeakAntibodies"))>0 then response.write "Yes" else if not objRS1.EOF then response.write "Yes" else response.write "No" %></td>
							<td>Cross Match:  <input type=radio name=txtCrossMatch value="Neg" <% If objRS("CrossMatch")="Neg" Then Response.Write "CHECKED"%>> Neg
								<input type=radio name=txtCrossMatch value="Pos" <% If  objRS("CrossMatch")="Pos" Then Response.Write "CHECKED"%>> Pos
								 <textarea name="txtCrossMatchInfo"  style="width:200px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("CrossMatchInfo")%></textarea>
								</td>
						
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="3">HLA: 
							<br />Recpt A: <i><%=objRS("HLAA1")%></i>; A: <i><%=objRS("HLAA2")%></i>; B: <i><%=objRS("HLAB1")%></i>; B: <i><%=objRS("HLAB2")%></i>; DR: <i><%=objRS("HLADR1")%></i>; DR: <i><%=objRS("HLADR2")%></i>
							<br />Donor A: <i><%=objRS("KHLAA1")%></i>; A: <i><%=objRS("KHLAA2")%></i>; B: <i><%=objRS("KHLAB1")%></i>; B: <i><%=objRS("KHLAB2")%></i>; DR: <i><%=objRS("KHLADR1")%></i>; DR: <i><%=objRS("KHLADR2")%></i>
							 </td>
						</tr>
						<tr><td><br /></td></tr>
						 <tr>
							<td colspan="3">Desensitization:
							<input type=radio name=txtDesensitization value=1 <% If objRS("Desensitization") Then Response.Write "CHECKED"%>> Yes
								<input type=radio name=txtDesensitization value=0 <% If not objRS("Desensitization") Then Response.Write "CHECKED"%>> No
								 <textarea name="txtDesensitizationInfo"  style="width:500px;height:30px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("DesensitizationInfo")%></textarea>
								</td>
						</tr>
						<tr><td><br /></td></tr>
						 <tr>
							<td colspan="3">Serology Mismatch: 
							<br />Recpt  CMV: <i><%=UCase(Left(objRS("CMVAb"),3))%></i>; EBV: <i><%=UCase(Left(objRS("EBVIgG"),3))%></i>; HCV: <i><%=UCase(Left(objRS("HCAb"),3))%></i>; HBVcAb: <i><%=UCase(Left(objRS("HBcAb"),3))%></i>; HBVsAg: <i><%=UCase(Left(objRS("HBsAg"),3))%></i>; HBVsAb: <i><%=UCase(Left(objRS("HBsAb"),3))%></i>; HIV: <i><%=UCase(Left(objRS("HIVScreening"),3))%></i>; RPR: <i><%=UCase(Left(objRS("RPR"),3))%></i>
							<br />Donor CMV: <i><%=objRS("KCMV")%></i>; EBV: <i><%=objRS("KEBV")%></i>; HCV: <i><%=objRS("KHCV")%></i>; HBVcAb: <i><%=objRS("KHBcAbV")%></i>; HBVsAg: <i><%=objRS("KHBsAgV")%></i>; HBVsAb: <i><%=objRS("KHBsAbV")%></i>; HIV: <i><%=objRS("KHIV")%></i>; RPR: <i><%=objRS("KRPR")%></i>
							 </td>
						</tr>
						<tr><td><br /></td></tr>
						 <tr>
							<td colspan="3">Pre-transplant Medical Hx:</td>
						</tr>
						<tr>
						    <td>Angina/CAD: <%=objRS("AnginaCAD") %></td>
						    <td>PVD: <%=objRS("PVD") %></td>
						    <td>CardioVD: <%if objRS("CDVDisease") then response.write "Yes" else response.write "No"%> CerebroVD: <%= objRS("CVD")%></td>
						</tr>
						<tr>
						    <td>COPD: <%=objRS("COPD") %></td>
						    <td colspan="2">Malignancy: <%= objRS("Malignancy")&" "&objRS("TypeMalignancy")%></td>
						</tr>
						<tr>
						    <td colspan="2">Previous Abd. Surgery: <%= objRS("PrevAbdSurg")&" "&objRS("PrevAbdSurgDetail")  %></td>
						    <td>Smoking Hx: <%= objRS("Smoked")&" "& objRS("SmokingHx")%></td>
						</tr>
						<tr><td><br /></td></tr>
						 <tr>
							<td colspan="3">Co-morbidity at time of transplant:</td>
						</tr>
						 <tr><td>Diabetes: 
						        <%If len(objRS("TxDiabetes"))>0 then%>
						             <input type=text name="txtTxDiabetes" maxlength=10 size=5 value="<%=objRS("TxDiabetes")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%else %>
							         <input type=text name="txtTxDiabetes" maxlength=10 size=5 value="<%=objRS("Diabetes")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%end if %>
							    </td>
							  <td>HTN:
							    <%If len(objRS("TxHTN"))>0 then%>
						             <input type=text name="txtTxHTN" maxlength=10 size=5 value="<%=objRS("TxHTN")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%else %>
							         <input type=text name="txtTxHTN" maxlength=10 size=5 value="<%=objRS("SysHypertension")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%end if %>
							  </td> 
							  <td>Vascular Dz:
							     <%If len(objRS("TxVascDz"))>0 then%>
						             <input type=text name="txtTxVascDz" maxlength=10 size=5 value="<%=objRS("TxVascDz")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%else %>
							         <input type=text name="txtTxVascDz" maxlength=10 size=5 value="<%=objRS("PVD")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							    <%end if %>
							  
							  Obesity: <input type=text name="txtObesity" maxlength=10 size=5 value="<%=objRS("Obesity")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							  Anticoagulation: <input type=text name="txtAnticoagulation" maxlength=10 size=5 value="<%=objRS("Anticoagulation")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							  </td> 
						</tr>
						<tr><td><br /></td></tr>
						 <tr>	
							<td colspan="3"> <textarea name="txtComorbidity"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("Comorbidity")%></textarea></td>
						</tr>
					</table>
					<% objRS1.Close
						Set objRS1 = Nothing%>
					<hr>
				
                    
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><font size="+1"><b>Induction: ATG/Simulect</b></font></td>
							<td ><font size="+1"><b>Current Maintenance Immuno</b></font></td>
						</tr>
					
					    <tr><td>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&objRS("PatientID")&" and (Immuno='ATG' or Immuno='Simulect' ) order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<tr><td>None</td></tr>"
							End If%>
							<%Do While Not objRS1.EOF%>
							
							<%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")%><br>
							<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>
							<td>
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Immunosup Where PatientID="&objRS("PatientID")&" and Immuno<>'ATG' and  Immuno<>'Simulect' and StartDate <= '"&Now()&"' and  (StopDate is Null or StopDate > '"&Now()&"' )  order by StartDate" , oConn, 1, 3%>
							<%If objRS1.EOF then
							response.write"<tr><td>None</td></tr>"
							End If%>
							<%Do While Not objRS1.EOF%>
							
							<%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")%><br>
							<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
							</td>
						</tr>	
					
					</table>			
					<hr>
							
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td colspan ="3"><font size="+1"><b>Operative: </b></font></td>
						</tr>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Open "Select * From InPatients Where PatientID="&objRS("PatientID")&" and AdmitDate='"&objRS("AdmitDate")&"' " , oConn, 1, 3%>

					    <tr>
					        <td>Blood loss: <%=objRS("EBL")%>ccs</td>
					        <td>Transfused blood: <%=objRS("Transfused")%></td>
					    </tr>
					   
					    <tr><td><br /></td></tr>
						 <tr>	
							<td >Technical Issues:</td>
							<td></td>
						</tr>
						<tr>
							<td colspan="2"><textarea name="txtTechIssues"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("TechIssues")%></textarea></td>
						</tr>
					    <tr><td><br /></td></tr>
						 <tr>	
							<td>Re-operation:</td>
							<td></td>
						</tr>
						<tr>	
							<td colspan="2"><textarea name="txtReOperation"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("ReOperation")%></textarea></td>
						</tr>
						<tr>
					        <td>LOS: <%if not objRS1.EOF then response.write DateDiff("d", objRS1("AdmitDate"), objRS1("DischargeDate"))%> days</td>
					        <td></td>
					    </tr>
						 <%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing %>
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size="+1"><b>Post-operative Events: </b></font></td>
						</tr>
					
		                </tr>
		             </table>   
					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From Events Where PatientID="&objRS("PatientID")&" and (EventDate>'"&objRS("TxDate")&"' or ReportDate>'"&objRS("TxDate")&"')order by EventDate" , oConn, 1, 3%>
                        Clinical Events:
						<%Do While Not objRS1.EOF%>
						<br />on <%=objRS1("EventDate")&" for "&objRS1("Area")&": "& objRS1("Type")&" "& objRS1("OtherType")&" treated: "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%>
						<%If Len(objRS1("ResolvedDate"))>0 Then Response.Write" resolved on: "& objRS1("ResolvedDate")%>
						<%If objRS1("LeadsToLoss")="True" Then Response.Write" and leaded to graft loss "%>
                      
						<%objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>	
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td>Issues:<br /><textarea name="txtPostOpEvents"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("PostOpEvents")%></textarea></td>
					    </tr>
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><font size="+1"><b>Infection: </b></font></td>
						</tr>
						<tr>
						<td>Issues:<br /><textarea name="txtInfectionIssues"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("InfectionIssues")%></textarea></td>
					    </tr>
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><font size="+1"><b>Social Support: </b></font></td>
						</tr>
						<tr>
						<td>Issues:<br /><textarea name="txtSocialIssues"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("SocialIssues")%></textarea></td>
					    </tr>
					</table>	
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td ><font size="+1"><b>Other Issues: </b></font></td>
						</tr>
						<tr>
						<td>Issues:<br /><textarea name="txtOtherIssues"  style="width:600px;height:50px;border-style: solid; border-width: 0px 0px 1px 0px;"><%=objRS("OtherIssues")%></textarea></td>
					    </tr>
					</table>	
					<hr>
					
                    <table border=0 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td>                
                         <%If FullAccess then%>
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


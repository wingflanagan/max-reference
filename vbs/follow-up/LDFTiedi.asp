<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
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
					Dim strVisitType
					strVisitType = ""
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


                    Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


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

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">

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

					<p>
					<%
					
					
					Dim UserSSN
					Dim ViewSSN
					Set UserSSN=Server.CreateObject("ADODB.recordset")
					Set UserSSN = oConn.Execute("SELECT SSNAccess FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					If UserSSN.EOF then
					ViewSSN=FALSE
					Else
						If UserSSN("SSNAccess")=TRUE then
						ViewSSN=TRUE
							Else
						ViewSSN=FALSE
						End If
					End IF
					UserSSN.Close
					Set UserSSN=Nothing


					%>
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
					
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b>SSN: <%If ViewSSN then response.Write objRS2("SSN") else response.Write "###-##-"&Right(objRS2("SSN"),4)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b>State: <%=objRS2("State")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>Zip: <%=objRS2("Zip")%></b></Font></td>
							</tr>
					</table>
					<hr>
					
					<%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select Organ from Workup where PatientID="&Request.QueryString("ID")&" ORDER BY ReferralDate desc", Oconn, 1, 3
								%>


				<% 


	If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE FUVisits SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", UnosPatientStatus = '" &Cstr(Request.Form("txtUnosPatientStatus")) & "' "
					If Len(Request.Form("txtLastDate"))=0 Then
						strSQL = strSQL & ", LastDate = Null"
					Else
						strSQL = strSQL & ", LastDate = '"& Cstr(Request.Form("txtLastDate"))&"'"
					End If
					strSQL = strSQL & ", FunctionStatus = '" &Cstr(Request.Form("txtFunctionStatus")) & "' "
					strSQL = strSQL & ", PhyCapacity = '" &Cstr(Request.Form("txtPhyCapacity")) & "' "
					strSQL = strSQL & ", LossInsurance = '" &Cstr(Request.Form("txtLossInsurance")) & "' "
					If Len(Request.Form("txtWeightDate"))=0 Then
						strSQL = strSQL & ", WeightDate = Null"
					Else
						strSQL = strSQL & ", WeightDate = '"& Cstr(Request.Form("txtWeightDate"))&"'"
					End If
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", lbsWeight = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
					End If
					strSQL = strSQL & ", STWeight = '" &Cstr(Request.Form("txtSTWeight")) & "' "	
					strSQL = strSQL & ", Hospitalized = '" &Cstr(Request.Form("txtHospitalized")) & "' "
					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", LabDate = Null"
					Else
						strSQL = strSQL & ", LabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					If Len(Request.Form("txtSerumCr"))>0 Then
						strSQL = strSQL & ", SerumCr = "& CDbl(Request.Form("txtSerumCr"))
					End If
					strSQL = strSQL & ", STSerumCr = '" &Cstr(Request.Form("txtSTSerumCr")) & "' "
					If Len(Request.Form("txtBPSystolic"))=0 Then
						strSQL = strSQL & ", BPSystolic = Null"
					Else
						strSQL = strSQL & ", BPSystolic = "& CInt(Request.Form("txtBPSystolic"))
					End If
					If Len(Request.Form("txtBPDiastolic"))=0 Then
						strSQL = strSQL & ", BPDiastolic = Null"
					Else
						strSQL = strSQL & ", BPDiastolic = "& CInt(Request.Form("txtBPDiastolic"))
					End If
					strSQL = strSQL & ", Hypertension = '" &Cstr(Request.Form("txtHypertension")) & "' "
					strSQL = strSQL & ", Date1stDialyzed = '"& Cstr(Request.Form("txtDate1stDialyzed")) & "'"
					strSQL = strSQL & ", Dialysis = '" &Cstr(Request.Form("txtDialysis")) & "' "
					strSQL = strSQL & ", Diabetes = '" &Cstr(Request.Form("txtDiabetes")) & "' "
					strSQL = strSQL & ", MedSugar = '" &Cstr(Request.Form("txtMedSugar")) & "' "
					strSQL = strSQL & ", MethodInsulin = '" &Cstr(Request.Form("txtMethodInsulin")) & "' "
					strSQL = strSQL & ", MethodDiet = '" &Cstr(Request.Form("txtMethodDiet")) & "' "
					strSQL = strSQL & ", UrineProtein = '" &Cstr(Request.Form("txtUrineProtein")) & "' "
					strSQL = strSQL & ", ProteinRatio = '" &Cstr(Request.Form("txtProteinRatio")) & "' "
					strSQL = strSQL & ", DonorReadmit = '" &Cstr(Request.Form("txtDonorReadmit")) & "' "
					strSQL = strSQL & ", DonorKComplication = '" &Cstr(Request.Form("txtDonorKComplication")) & "' "
					strSQL = strSQL & ", DonorSpecifyComplication = '" &Cstr(Request.Form("txtDonorSpecifyComplication")) & "' "
					If Len(Request.Form("txtReadmitDate"))=0 Then
						strSQL = strSQL & ", ReadmitDate = Null"
					Else
						strSQL = strSQL & ", ReadmitDate = '"& Cstr(Request.Form("txtReadmitDate"))&"'"
					End If
					
					strSQL = strSQL & ", ReadmitReason = '" &Cstr(newstr(Request.Form("txtReadmitReason"))) & "' "
					strSQL = strSQL & ", ProblemList = '" &Cstr(newstr(Request.Form("txtProblemList"))) & "' "
					
					If Len(Request.Form("txtBilirubin"))>0 Then
						strSQL = strSQL & ", Bilirubin = "& CDbl(Request.Form("txtBilirubin"))
					End If
					If Len(Request.Form("txtAST"))>0 Then
						strSQL = strSQL & ", AST = "& CDbl(Request.Form("txtAST"))
					End If
					If Len(Request.Form("txtALT"))>0 Then
						strSQL = strSQL & ", ALT = "& CDbl(Request.Form("txtALT"))
					End If
					If Len(Request.Form("txtAlkPhos"))>0 Then
						strSQL = strSQL & ", AlkPhos = "& CDbl(Request.Form("txtAlkPhos"))
					End If
					If Len(Request.Form("txtSerumAlb"))>0 Then
						strSQL = strSQL & ", SerumAlb = "& CDbl(Request.Form("txtSerumAlb"))
					End If
					If Len(Request.Form("txtINR"))>0 Then
						strSQL = strSQL & ", INR = "& CDbl(Request.Form("txtINR"))
					End If
					If Len(Request.Form("txtPlateletCount"))>0 Then
						strSQL = strSQL & ", PlateletCount = "& CDbl(Request.Form("txtPlateletCount"))
					End If
					strSQL = strSQL & ", DonorLComplication = '" &Cstr(Request.Form("txtDonorLComplication")) & "' "
					strSQL = strSQL & ", BileLeak = '"& Cstr(Request.Form("txtBileLeak"))&"'"
					strSQL = strSQL & ", Abscess = '"& Cstr(Request.Form("txtAbscess"))&"'"
					strSQL = strSQL & ", HepResection = '"& Cstr(Request.Form("txtHepResection"))&"'"
					strSQL = strSQL & ", LLDFailure = '"& Cstr(Request.Form("txtLLDFailure"))&"'"
					strSQL = strSQL & ", IncHernia = '"& Cstr(Request.Form("txtIncHernia"))&"'"
					If Request.Form("txtDonorAddedtoUNOS")=1 Then
						strSQL = strSQL & ", DonorAddedtoUNOS = 1"
					Else
						strSQL = strSQL & ", DonorAddedtoUNOS = 0"
					End If
					
					
					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" & Request.QueryString("VID")&") "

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

					'Set required variables
					adCmdText = 1

				


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "
					strSQL = strSQL & ", Working = '" &Cstr(Request.Form("txtWorking")) & "'"
					strSQL = strSQL & ", EmploymentStatus = '" &Cstr(Request.Form("txtEmploymentStatus")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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

					Set objRS2 = objCmd2.Execute
		End If%>
					
                    <font size=+1><b>UNET TIEDI - Living <%=objRS2("Program")&" "&objRS2("VisitType")%></b></font>
					
					<hr color="#191995">
					
			
				<Table border=0 cellpadding="0" cellspacing="2" width="100%">

					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Donor Status</b></td>
					</tr>
					
					<tr><form action="LDFTiedi.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							<td>Date of last contact:</td>
						    <td><%=objRS2("LastDate")%> 
							or Death Date:<%=objRS2("DeathDate")%></td>
						</tr>
						<tr>
						<td bgcolor="#dbdbdb">Most recent Donor Status:</td>
						<td> <%=objRS2("UnosPatientStatus")%>
						</td>
						</tr>
						
						<tr>
							<td >Primary Cause of Death</td>
							
							<td colspan="2" ><%=objRS2("CauseDeath")%></td>
							
						</tr>
						<tr>
                            <td> </td>
							<td>Specify:<%=objRS2("DeathSpec")%></td>
						</tr>
				
						
						<tr><td colspan=2><hr></td></tr>
						<tr>
						    <td bgcolor="#dbdbdb">Functional Status:</td>
						    <td><%=objRS2("FunctionStatus")%></td>
						</tr>	
						<tr><td colspan=2><hr></td></tr>
						<tr>
						    <td >Physical Capacity:</td>
						    <td><%=objRS2("PhyCapacity")%></td>
						</tr>
						<tr><td bgcolor="#dbdbdb">Working for Income:</td>
							<td> <%=objRS2("Working")%></td>
                        </tr>
                        <tr><td >Specify:</td>
                            <td><%=objRS2("EmploymentStatus")%></td>
                        </tr>
                        <tr><td bgcolor="#dbdbdb">Loss of Medical Insurance Due to Donation:</td>
							<td> <%=objRS2("LossInsurance")%></td>
                        </tr>
                        <tr><td colspan=2><hr></td></tr>
				</table>
				<Table border=0 cellpadding="0" cellspacing="2" width="100%">

					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Clinical Information</b></td>
					</tr>
					
					<tr><td>Current weight:</td>
					    <td>Date:<%=objRS2("LastDate")%><br /><%=objRS2("kgWeight")%>kg. 
					    ST= <%=objRS2("STWeight")%></td>
				    </tr>	 
				      <tr><td colspan=2><hr></td></tr>   
					    <tr><td bgcolor="#dbdbdb">ER or urgent care visit related to donation:</td>
							<td><%=objRS2("Hospitalized")%></td>
                    </tr>
                    <tr><td colspan=2><hr></td></tr>
				<%if objRS3("Organ")="Kidney" then  %>	
					
					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Kidney Clinical Information</b></td>
					</tr>
					<tr><td></td>
						 <td>Lab Date:<%=objRS2("LabDate")%>
						 ST= <%=objRS2("STSerumCr")%></td>
				    </tr>
					 <tr><td bgcolor="#dbdbdb">Serum Creatinine:</td>
					       <td><%=objRS2("SerumCr")%>mg/dl</td> </tr>
					 <tr><td >Blood Pressure Systolic:</td>
					     <td><%=objRS2("BPSystolic")%>mm/Hg</td>   
					 </tr>
					 <tr><td bgcolor="#dbdbdb">Blood Pressure Diastolic:</td>
					     <td><%=objRS2("BPDiastolic")%>mm/Hg</td>
					 </tr>
					 <tr><td colspan=2><hr></td></tr>
					 <tr>
							<td >Hypertension requiring medication:</td>
							<td><%=objRS2("Hypertension")%></td>

						</tr>
					 <tr><td colspan=2><hr></td></tr>
					 <tr>
							<td bgcolor="#dbdbdb">Urinalysis</td>
							<td >Urine Protein:<%=objRS2("UrineProtein")%>

							<br />or Protein-Creatinine Ratio:<%=objRS2("ProteinRatio")%>GM/GM</td>
						</tr> 
					 
					 <tr><td colspan=2><hr></td></tr>	
						
						<tr>
							<td >Maintenance Dialysis</td>
							<td ><%=objRS2("Dialysis")%>
							<% If objRS2("Dialysis")="Yes" then%>
							If Yes, date first dialyzed <%=objRS2("Date1stDialyzed")%>
							<%end if %>
								</td>

						</tr>
                        <tr>
							<td bgcolor="#dbdbdb">Diabetes</td>
							<td > <%=objRS2("Diabetes")%></td>

						</tr>
						<%if objRS2("Diabetes")="Yes" then %>
						<tr><td></td>
						    <td >If Yes, Treatment:
					        <br />	<input type=checkbox name=txtMethodInsulin value=Yes <% If objRS2("MethodInsulin")="Yes" Then Response.Write "CHECKED"%>>Insulin
							 <br />   <input type=checkbox name=txtMedSugar value=Yes <% If objRS2("MedSugar")="Yes" Then Response.Write "CHECKED"%>>Oral Hypoglycemic Agent
							 <br />   <input type=checkbox name=txtMethodDiet value=Yes <% If objRS2("MethodDiet")="Yes" Then Response.Write "CHECKED"%> >Diet</td>
						
						</tr>	 
						<%end if %>   
						<tr><td colspan=2><hr></td></tr>
             
				
					<%end if %>
					<%if objRS3("Organ")="Liver" then  %>	
					<tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Liver Clinical Information</b></td>
					</tr>
					<tr><td>Most recent lab values:</td>
						 <td>Lab Date:<%=objRS2("LabDate")%>
						 ST=<%=objRS2("STSerumCr")%></td>
				    </tr>
					 <tr><td bgcolor="#dbdbdb">Total Bilirubin:</td>
					       <td><%=objRS2("Bilirubin")%> mg/dl</td> </tr>
					<tr><td bgcolor="#dbdbdb">SGOT/AST:</td>
					       <td><%=objRS2("AST")%> U/L</td> </tr>
					<tr><td bgcolor="#dbdbdb">SGPT/ALT:</td>
					       <td><%=objRS2("ALT")%> U/L</td> </tr>
					<tr><td bgcolor="#dbdbdb">Alkaline Phosp:</td>
					       <td><%=objRS2("AlkPhos")%> units/L</td> </tr>
					<tr><td bgcolor="#dbdbdb">Serum Albumin:</td>
					       <td><%=objRS2("SerumAlb")%> g/dl</td> </tr>
					<tr><td bgcolor="#dbdbdb">Serum Creatinine:</td>
					       <td><%=objRS2("SerumCr")%> mg/dl</td> </tr>
					<tr><td bgcolor="#dbdbdb">INR:</td>
					       <td><%=objRS2("INR")%></td> </tr>
					<tr><td bgcolor="#dbdbdb">Platelet count:</td>
					       <td><%=objRS2("PlateletCount")%> mL</td> </tr>
					
					 <tr><td colspan=2><hr></td></tr>
					 
					 <%end if %>
					
					 <tr><td colspan="2" bgcolor=#7C9DA1><font color=white><b>Complications</b></td>
					</tr>	
					<tr>
							<td >Has the donor been readmitted:</td>
							<td ><%=objRS2("DonorReadmit")%></td>
						
							</tr>
							<% If objRS2("DonorReadmit")="Yes" then%>
							<tr><td></td>
							    <td>If Yes, Date of Readmission: <%=objRS2("ReadmitDate")%></td>
							</tr>
							<tr><td></td>    
							    <td>Reason: <%=objRS2("ReadmitReason")%></td>
							</tr>
							<%end if %>
							
					 <%if objRS3("Organ")="Kidney" then  %>				
					<tr>
							<td bgcolor="#dbdbdb">Kidney Complications:</td>
							<td > <%=objRS2("DonorKComplication")%>
						        <br />Specify: <%=objRS2("DonorSpecifyComplication")%></td>
							</tr>	
							
					<tr><td colspan=2><hr></td></tr>	
					<tr>
							<td >Other Complications:</td>
							<td><%=objRS2("ProblemList")%></td>

						</tr>	
					<%end if %>		
					 <%if objRS3("Organ")="Liver" then  %>		
					<tr>
							<td bgcolor="#dbdbdb">Liver Complications:</td>
							<td > <%=objRS2("DonorLComplication")%></td>
							</tr>	
							<tr><td ></td>
							    <td>If Yes, <br /><input type=checkbox name=txtBileLeak value=Yes <% If objRS2("BileLeak")="Yes" Then Response.Write "CHECKED"%> >Bile Leak
							    <br /><input type=checkbox name=txtHepResection value=Yes <% If objRS2("HepResection")="Yes" Then Response.Write "CHECKED"%> >Hepatic Resection
							    <br /><input type=checkbox name=txtAbscess value=Yes <% If objRS2("Abscess")="Yes" Then Response.Write "CHECKED"%> >Abscess
							    <br /><input type=checkbox name=txtLLDFailure value=Yes <% If objRS2("LLDFailure")="Yes" Then Response.Write "CHECKED"%> >Liver Failure
							    <br /><input type=checkbox name="txtDonorAddedtoUNOS" value=1 <% If objRS2("DonorAddedtoUNOS") Then Response.Write "CHECKED"%> >On UNOS Waitlist
							    <br /><input type=checkbox name=txtIncHernia value=Yes <% If objRS2("IncHernia")="Yes" Then Response.Write "CHECKED"%> >Incisional Hernia
							     <br />Other:<input type=text name="txtDonorSpecifyComplication" size=30 maxlength=50 value="<%=objRS2("DonorSpecifyComplication")%>"></td>
							</tr>
					<tr><td colspan=2><hr></td></tr>
					<tr>
							<td >Other Complications:</td>
							<td><%=objRS2("ProblemList")%></td>

						</tr>				
					<%end if %>			
				</table>
			
					
		
				
				
				<hr color="#191995">

				


			<%

        objRS3.Close
		Set objRS3 = Nothing
		
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


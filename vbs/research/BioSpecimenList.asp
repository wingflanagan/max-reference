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

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>


				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim objCmd2
					Dim objParm2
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



				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")

				adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					%>

			<td valign="top" width="597">
			<%


				'Verify user access rights
					Dim BioRS
					Dim BioAccess
					Set BioRS=Server.CreateObject("ADODB.recordset")
					Set BioRS = oConn.Execute("SELECT * FROM max_adm.BioRepositoryAccess WHERE UserLogin = '" &Session("user_id")& "'")

					If BioRS.EOF then
					BioAccess=False
					Else
					BioAccess= True
					End IF

					BioRS.Close
					Set BioRS=Nothing


		If BioAccess then


' *******************************************************************************************************
' * Step1: Display the Bio data for authorized users
' *******************************************************************************************************
				%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Bio Specimen Repository</b></font></td>
					</tr>
					</table>

					<h2>Find Subject</h2>
					<Form Action="BioSpecimenList.asp" method=post name=frmDisplay>
					Enter Patient ID Number : <Input Type="text" size=11 Name="txtPatientIDNumber">
					<input type="hidden" name="Action" value="Find">
					<Input  Type="submit" Value="Submit">

                    <%If Len(Request.Form("txtPatientIDNumber"))>0 then
			            Set objRS =  Server.CreateObject("ADODB.Recordset")
				        objRS.Open "Select PatientDemographic.PatientID, PatientDemographic.HospitalNum, PatientDemographic.LastName, PatientDemographic.FirstName from max_adm.BioSpecimenConsent INNER JOIN PatientDemographic ON max_adm.BioSpecimenConsent.PatientID = PatientDemographic.PatientID where max_adm.BioSpecimenConsent.PtIDNumber='"&Request.Form("txtPatientIDNumber")&"' ", Oconn, 1, 3

			             If objRS.EOF then
			                 Response.write "<font color=red>NO PATIENT FOUND</font>"
			             Else %>
			                <%if InStr(Request.Form("txtPatientIDNumber"),"LU")>0 then %>
			                     <b><%=Request.Form("txtPatientIDNumber")%> for <a target=lung href=<%=Session("max2Url")%>lung/default.aspx?tab=rsch&page=vbs/lung/research/BioSpecimenPatient.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("Lastname")&", "&objRS("Firstname")%></a></b>
					        <%elseif InStr(Request.Form("txtPatientIDNumber"),"HR")>0 then %>
					              <b><%=Request.Form("txtPatientIDNumber")%> for <a target=heart href=<%=Session("max2Url")%>heart/default.aspx?tab=rsrch&page=vbs/heart/research/BioSpecimenPatient.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("Lastname")&", "&objRS("Firstname")%></a></b>
					        <%else %>
					            <b><%=Request.Form("txtPatientIDNumber")%> for <a target=_top href=<%=Session("max2Url")%>default.aspx?tab=rsrch&page=vbs/research/BioSpecimenPatient.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS("HospitalNum")%>><%=objRS("LastName")%>, <%=objRS("FirstName")%></a></b>
					        <%end if %>
					     <% End If

			             objRS.Close
				         Set objRS=Nothing

			        End If%>
                    </Form>

					<h2>Reports</h2>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenPatientEnrolled.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Patients Enrolled Table</font></td>
							<td >	</td>

							<td><input type=submit name=btnSubmit value="View"></td>
							</form>
						</tr>


					<tr><form target="report" action="BioSpecimenByType.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Specimen Table</font></td>
							<td>by type:<Select name=txtType>
											<Option>
											<Option>BAL
											<Option>Blue Top
											<Option>Gargle
											<Option>Gold Top
											<Option>Lavender Top
											<Option>Lime Top
											<Option>Orange Top
											<Option>PAX DNA
											<Option>PAX RNA
											<Option>PBMC
											<Option>Plasma
											<Option>Red Top
											<Option>Serum
											<Option>Stool
											<Option>Urine
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenPatientEnrolledFromTo.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">All Patient Enrolled with CMV Status</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr><form target="report" action="BioSpecimenCollected.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">All Specimen Collected</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenSent.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">All Specimen Sent</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr><form target="report" action="BioSpecimenPatientLiver.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Liver Specimen and Diagnosis</font></td>
							<td >	</td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
                        <tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenPatientLung.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Lung Specimen and Diagnosis</font></td>
							<td >	</td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						 <tr><form target="report" action="BioSpecimenPatientHeart.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Heart Specimen and Diagnosis</font></td>
							<td >	</td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenPatientLH.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Multi-organ Specimen and Diagnosis</font></td>
							<td >	</td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>

						<tr ><form target="report" action="BioSpecimenByPostDx.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Specimen by Post-Tx Diagnosis</font></td>
							<td>Organ:<Select name=txtOrgan>
											<Option>Heart
											<Option>Kidney
											<Option>Liver
											<Option>Lung
											</Select>

							Dx:<Select name=txtDx>
											<Option>CMV-PCR
											<Option>EBV-PCR
											<Option>TB-Ag
											<Option>RVI-PCR
											<Option>Fungal
											</Select></td>
							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenPreFU.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Pre-Tx Patient Labs Follow-ups</font></td>
							<td></td>
							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr ><form target="report" action="BioSpecimenFollowup.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Post-Tx Patient Labs Follow-ups</font></td>
							<td>Month Tx:<Select name=txtMonth>
											<Option>
											<Option >January
											<Option >February
											<Option >March
											<Option >April
											<Option >May
											<Option >June
											<Option >July
											<Option>August
											<Option>September
											<Option >October
											<Option >November
											<Option >December
											</select></td>
							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
						<tr bgcolor="#dbdbdb"><form target="report" action="BioSpecimenClinicVisit.asp" method=post name=frmDisplay>
							<td ><font face="Arial Black">Patients Enrolled and Next Clinic Visit</font></td>
							<td >	between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date: <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>

							<td><input type=submit name=btnSubmit value="View"></td></form>
						</tr>
					</table>


					<%
				Else

' *******************************************************************************************************
' * Step2: Display the  message for unauthorized users
' *******************************************************************************************************
					%>

					<Font color="red">You don't have IRB approval for the Transplant Biospecimen Repository.
					<br>Contact the project director for authorization.</font>

			<%End IF%>



					<%oConn.Close
					Set oConn = Nothing%>
					<br>


					</td>
			</tr>
		</table>
	</body>

</html>


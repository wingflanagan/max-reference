<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim objRS7
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim strSQL7
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim patno
					Dim CalculINR
					Dim tatyana
					Dim conn_mind
					Dim ISReviewer
					Dim note
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					Dim objRSNC
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim MRN
					Dim jstep
					Dim objRSU
					Dim AuthReviewID
					AuthReviewID=""
					Dim MindRSTest
					DIm objRSTest
					Dim UserRS1
					Dim UserRS
					Dim UserNC
					Dim myMail
					Dim sql1
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					 Server.ScriptTimeout = 180

				
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					adCmdText = 1
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
                    ISReviewer=0
                    If not UserRS1.EOF then
                     if UserRS1("Job")="ID Reviewer" or UserRS1("EmployeeLogin")="kbritten" or UserRS1("EmployeeLogin")="mpeccoud" then
                     ISReviewer=1
                     end If
                    End If
					
			
%>

				<td valign="top" width="597">
<%


			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>Coronavirus Vaccine - Infectious Disease Review</b></font></td>
					</tr>
			</table>
		
			<p><font color="#191995" size=3><b>All Solid Organs Post-Transplant Patients - COVID Vaccine Given Within the Last Week</b></font>
			<br>Immunizations from Epic & Orca <br ><font color=red>It may take up to 24 hours for new or outside imported vaccines to display.</font></p>
			
			<%

            if Request.QueryString("ORD")="PA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCovidVaccinePost   order by LastName ASC, ImmunizDt Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="OR" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCovidVaccinePost  order by Organ, LastName ASC, ImmunizDt Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="DA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCovidVaccinePost order by ImmunizDt DESC, LastName ASC" , oConn, 1, 3
            Else
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCovidVaccinePost  order by ImmunizDt desc, LastName Asc" , oConn, 1, 3
            End If
	
			
			If not objRS1.EOF  then%>
            
            		
			
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
			   
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusVaccinePost.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Current Status</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusVaccinePost.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Vaccine</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusVaccinePost.asp_ORD=DA ><font size="-1">Date Given</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Unit in House</font></th>
			
				
			<%
				objRS1.MoveFirst
				Do While not objRS1.EOF

				patno = "U" & Replace(objRS1("HospitalNum"),"-","")

				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				
				if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
				objRS4.Open "Select TxDate from LungTransplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				Elseif objRS1("Organ")="Heart" then
				objRS4.Open "Select TxDate from HeartTransplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				Else
				objRS4.Open "Select TxDate from Transplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				End if


				Set objRS7 = Server.CreateObject("ADODB.Recordset")
				strSQL7 = "Select TxDate from dbo.PatientDemographic INNER JOIN dbo.PreviousTX ON dbo.PatientDemographic.PatientID = dbo.PreviousTX.PatientID WHERE  PatientType = 'Outside Tx'  AND dbo.PreviousTX.PatientID =" &objRS1("PatientID")&"   "
				objRS7.Open strSQL7, oConn,1 , 3%>

				<tr>
				   
					<td align="center" width="14%">
                    <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%elseif objRS1("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=demog&page=vbs/Heart/patient/demographic.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%end if %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("MRN")%></font>&nbsp;</td>
					 <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<td align="center" width="14%"><font size="-2"><%=objRS1("LungPatientStatus")%></font>&nbsp;</td>
					<%elseif objRS1("Organ")="Heart" then %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HeartPatientStatus")%></font>&nbsp;</td>
					<%else %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("PatientStatus")%></font>&nbsp;</td>
					<%end if %>
					<td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("TxDate")%><%If objRS1("PatientType")="Outside Tx" and not objRS7.EOF then Response.write objRS7("TxDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("Immuniz")%></font>&nbsp;</td>
					<td align="center">
					<font size="-2"><a href="https://mindscape.mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_lab+<%=patno%>+0+1+0" target="Mindscape"><%=objRS1("ImmunizDt")%></a></font></td>

                     <td align="center"><font size="-2">
                    <%Set objRS3 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,''),sv.hosp_id FROM patient p, sv_ip s, transfer t left join service sv on t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&patno&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
                    If Not objRS3.EOF Then
                    
                        if objRS3("hosp_id")="U" then 
                        Response.Write "UWMC "& objRS3("Unit")
                        elseif objRS3("hosp_id")="W" then 
                        Response.Write "NWH "& objRS3("Unit")
                        elseif objRS3("hosp_id")="H" then 
                        Response.Write "HMC "& objRS3("Unit")
                        else 
                        Response.Write objRS3("Unit")
                        end if
                        
                    End If 
                    objRS3.Close
			        Set objRS3 = Nothing%>
                    </font>&nbsp;</td>

					</tr>
			        <%objRS7.Close
					Set objRS7 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					
				objRS1.MoveNext
				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

	<br>
	

			<%
					
					oConn.Close
					Set oConn = Nothing
                    
                    conn_mind.Close
					Set conn_mind = Nothing
				
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>



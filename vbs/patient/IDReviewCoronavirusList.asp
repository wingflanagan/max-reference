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
					
'Old code when daily job wasn't running
If Session("user_id")="mpeccou" then										

    Set objRS = Server.CreateObject("ADODB.Recordset")
    objRS.Open "Select * from max_adm.qLastAllCurrentReferrals ", oConn,1,3

    Set objRS2 =  Server.CreateObject("ADODB.Recordset")
    objRS2.Open "Select * from max_adm.IDReviewCOVIDDate  ", oConn, 1, 3
         

    Do while not objRS.EOF
    MRN = "U" & Replace(objRS("HospitalNum"),"-","")
    sql1 = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,b.upd_dttm,b.specimen_type,m.mcode_label, result=isnull(r.result,-1),result_status=trim(isnull(b.result_status,'')),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND result_status <> 'X' "& _
            		" AND b.upd_dttm >='"&objRS2("LastKPLStartDate")&"'"& _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('NCVRT') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc" 	
            		
             Set MindRS1 = conn_mind.Execute(sql1)
     If not MindRS1.EOF then
     
        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from max_adm.IDReviewCOVID where (PatientID =" &objRS("PatientID")&") and CollectDate= '" &Cstr(MindRS1("collect_dttm"))&"' AND UpdateDate = '" & Cstr(MindRS1("upd_dttm"))&"' ", oConn, 1, 3
     
        If objRS1.EOF then     
                     strInsert = "Insert into max_adm.IDReviewCOVID (PatientID"
					strValues = "Values (" &CStr(objRS("PatientID")) & " "

                    strInsert = strInsert & ", Organ"
					strValues = strValues &", '" &Cstr(objRS("Organ"))&"' "

                   
					strInsert = strInsert & ", CollectDate"
					strValues = strValues &", '" &Cstr(MindRS1("collect_dttm"))&"' "

					strInsert = strInsert & ", Site"
					strValues = strValues &", '"& Cstr(MindRS1("mcode_label"))&"' "
					
					
					 strInsert = strInsert & ", Result"
					strValues = strValues &", '" & Cstr(newstr(MindRS1("result_txt")))&"' "
					
					
					strInsert = strInsert & ", Status"
					strValues = strValues &", '" & Cstr(MindRS1("result_status"))&"' "
					
					strInsert = strInsert & ", UpdateDate"
					strValues = strValues &", '" & Cstr(MindRS1("upd_dttm"))&"' "

                 
					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute  
			objRS1.Close
            Set objRS1 = Nothing		
					
        End if
     
     End if
      MindRS1.Close
      Set MindRS1 = Nothing
      
      
     
objRS.MoveNext
Loop        


objRS2.Close
Set objRS2 = Nothing

objRS.Close
Set objRS = Nothing

End if

'If ID reviewer click SAVE
If Request.Form("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7'  ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update IDReview table
						strSQL = "UPDATE  max_adm.IDReviewCOVID SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string
						If Request.Form("txtReviewed"&objRS1("idID"))=1 then
						strSQL = strSQL & ", Reviewed = '1'"
						strSQL = strSQL & ", ReviewedBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
						End IF

						
						'Set the Where clause
						strSQL = strSQL & " Where (idID =" & objRS1("idID")&") "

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
	
	'Insert external covid-19 results
	If Request.Form("btnSubmit") = "Add" Then
	  If Len(Request.Form("txtNewMRN"))=0 or Len(Request.Form("txtNewOrgan"))=0 or Len(Request.Form("txtNewCollectDate"))=0 or Len(Request.Form("txtNewResult"))=0  then
        response.write "<font color=red>CANNOT ADD RESULT - DATA MISSING</font>"
        Else
        
        Set objRS = Server.CreateObject("ADODB.Recordset")
        objRS.Open "Select PatientID  from qAllPatients where PatientMRN='"&Request.Form("txtNewMRN")&"' ", oConn,1,3    
        
        if objRS.EOF then
            response.write "<font color=red>CANNOT ADD RESULT - INVALID U#######</font>"
        Else
        
					'Set required variables
					adCmdText = 1
					
					 strInsert = "Insert into max_adm.IDReviewCOVID (PatientID"
					strValues = "Values (" &CStr(objRS("PatientID")) & " "

                    strInsert = strInsert & ", Organ"
					strValues = strValues &", '" &Cstr(Request.Form("txtNewOrgan"))&"' "

                   
					strInsert = strInsert & ", CollectDate"
					strValues = strValues &", '" &Cstr(Request.Form("txtNewCollectDate"))&"' "

					strInsert = strInsert & ", Site"
					strValues = strValues &", 'COVID-19 External Result' "
					
					
					 strInsert = strInsert & ", Result"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewResult"))&"' "
					
					
					strInsert = strInsert & ", Status"
					strValues = strValues &", 'F' "
					
					strInsert = strInsert & ", UpdateDate"
					strValues = strValues &", '" &Now&"' "

                 
					
					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute  
					
			End if
			objRS.Close
            Set objRS = Nothing
			
			End If		
					
	End If				
%>

				<td valign="top" width="597">
<%


			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>Coronavirus - Infectious Disease Review</b></font></td>
					</tr>
			</table>
			<%
			Set objRS = Server.CreateObject("ADODB.Recordset")
            objRS.Open "Select datediff(mi,LastKPLDate,getdate())  from max_adm.IDReviewCOVIDDate ", oConn,1,3    %>
			<p><font color="#191995" size=3><b>All Solid Organs - Coronavirus Detection Results</b></font><br>Tests within 7 days as of <%=objRS(0)%> min ago </p>
			<%

            objRS.Close
            Set objRS = Nothing

            if Request.QueryString("ORD")="PA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7' order by LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="OR" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7' order by Organ, LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="DA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7' order by CultureDate DESC, LastName ASC" , oConn, 1, 3
             Elseif Request.QueryString("ORD")="SI" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7' order by Result , LastName ASC,CultureDate Asc" , oConn, 1, 3

            Else
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Reviewed=0 or Reviewed is NULL) and daysTested <='7'  order by CultureDate desc, LastName Asc" , oConn, 1, 3
            End If
	
			
			If not objRS1.EOF  then%>
            
            <form action="IDReviewCoronavirusList.asp" method="post" name="frmUpdate">
			 <%if ISReviewer=1 then %>
			 <input type=submit name=btnSubmit value="Save">
			 <%end if %>
			
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
			    <%if ISReviewer=1 then %>
				<th bgcolor="#dbdbdb"><font size="-1">Reviewed</font></th>
			     <%end if %>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusList.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Current Status</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusList.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Collect Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusList.asp_ORD=DA ><font size="-1">Update Date</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Site/Test</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewCoronavirusList.asp_ORD=SI><font size="-1">Result</font></a></th>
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
				    <%if ISReviewer=1 then %>
					<td align="center"><input type=checkbox name="txtReviewed<%=objRS1("idID")%>" value=1 ></td>
					<%end if %>
					<td align="center" width="14%">
                    <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%elseif objRS1("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=demog&page=vbs/Heart/patient/demographic.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%end if %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					 <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<td align="center" width="14%"><font size="-2"><%=objRS1("LungPatientStatus")%></font>&nbsp;</td>
					<%elseif objRS1("Organ")="Heart" then %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HeartPatientStatus")%></font>&nbsp;</td>
					<%else %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("PatientStatus")%></font>&nbsp;</td>
					<%end if %>
					<td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("TxDate")%><%If objRS1("PatientType")="Outside Tx" and not objRS7.EOF then Response.write objRS7("TxDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("CollectDate")%></font>&nbsp;</td>
					<td align="center">
					<font size="-2"><a href="https://mindscape.mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_lab+<%=patno%>+0+1+0" target="Mindscape"><%=objRS1("CultureDate")%></a></font></td>

					<td align="center"><font size="-2"><%=objRS1("Site")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=Left(objRS1("Result"),100)%></font>&nbsp;</td>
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

	</form>
	<br>
	 <%if ISReviewer=1 then %>
	 <font face="Arial Black">Add External COVID-19 Results</font>
	 <form action="IDReviewCoronavirusList.asp" method="post" name="frmUpdate">
		Patient U<font color="red">*</font><input type=text name=txtNewMRN size=6  maxlength=7 >	
		Organ<font color="red">*</font>: <Select name=txtNewOrgan>
											<Option>
											<Option>Heart
											<Option>Kidney
											<Option>Kidney&Pancreas
											<Option >Liver
											<Option >Lung
											<Option>Pancreas
											</Select>
		Collect Date<font color="red">*</font>:<input type=text name=txtNewCollectDate size=8 onBlur="validate_date(this,'CollectDate')" maxlength=10 > 
		Result<font color="red">*</font>:<Select name=txtNewResult>
											<Option>
											<Option>Negative
											<Option>Positive
											
											</Select>
			 <input type=submit name=btnSubmit value="Add">
			 
	</form>		 
	 <%end if %>

                         <form target="report" action="../reports/listIDReviewCOVID.asp" method=post name=frmDisplay ID="Form3">
							<font face="Arial Black">All COVID-19 Results</font>
							between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text3">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text4">
							
							<input type=submit name=btnSubmit value="View" ID="Submit2">
							
							</form>
							
							
                         <form target="report" action="../reports/listIDReviewCOVIDPOS.asp" method=post name=frmDisplay ID="Form1">
							<font face="Arial Black">All COVID-19 POSITIVE Results</font>
							between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text1">
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10 ID="Text2">
							
							<input type=submit name=btnSubmit value="View" ID="Submit1">
							
							</form>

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



<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim PersonCounter
					Dim ObjRS
					Dim Counter
					Dim objRS3
					Dim patno
					Dim conn_mind

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Transplant Program</font></center>
						<center><font size=+2>List #7 of <%=Request.Form("txtOrgan")%> Transplant Program Patients Currently Inpatient as of <%=Date%> </font></center>
						<br>
						<br>
<%if Request.Form("txtOrgan")="Heart" then
        Set objRS2 = Server.CreateObject("ADODB.Recordset")
        strOpen = "SELECT distinct 'Heart' AS Program, dbo.PatientDemographic.LastName + N', ' + dbo.PatientDemographic.FirstName AS PatientName, dbo.PatientDemographic.HospitalNum" & _
        " FROM dbo.PatientDemographic INNER JOIN dbo.HeartTransplants ON dbo.PatientDemographic.PatientID = dbo.HeartTransplants.PatientID" & _
        " ORDER BY PatientName"
        objRS2.Open strOpen , Oconn, 1, 3

          PersonCounter=0
	%>
          <table border=1 cellpadding="0" cellspacing="0" width="100%">
          <th >#</th>
          <%For each ofield in objRS2.Fields%>
            <th><%=ofield.name%></th>
          <%next%>
          <th>Admitted</th>
          <th>Unit</th>
          <%Do while not objRS2.EOF
             patno = "U" & Replace(objRS2("HospitalNum"),"-","")
             Set objRS3 = conn_mind.Execute("SELECT s.sv_dt,t.unit_cd" & _
             " FROM patient p,sv_ip s,transfer t" & _
             " WHERE  p.pat_no = '"&patno&"'" & _
             " AND p.pat_no = s.pat_no" & _
             " AND s.pat_no = t.pat_no" & _
             " AND s.sv_seq = t.sv_seq" & _
             " AND isnull(s.disch_dt,'') = ''" & _
             " AND isnull(t.eff_thru_dttm,'') = ''" & _
             " AND t.last_trans = 'y'")
             If Not objRS3.EOF Then
            	PersonCounter = PersonCounter+1
				Response.write "<tr><td>"&PersonCounter&"</td>"
            	For each ofield in objRS2.Fields
            		Response.write "<td>"&ofield.value & "&nbsp;</td>"
            	next
            	Response.write "<td>"&objRS3("sv_dt")&"</td><td>"&objRS3("unit_cd")&"</td></tr>"
             End If
             objRS3.Close
			 Set objRS3 = Nothing
             objRS2.MoveNext
          Loop%>
          </table>
          <%
          objRS2.Close
          Set objRS2 = Nothing %>
<%else %>

        <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
            strOpen = "Select * from max_adm.listCMSInpatients where Program = '"&Request.Form("txtOrgan")&"' order by AdmitDate desc "

            objRS1.Open strOpen , Oconn, 1, 3

        PersonCounter=0
	%>
            <table border=1 cellpadding="0" cellspacing="0" width="100%">
            <th >#</th>
            <%For each ofield in objRS1.Fields%>
            <th><%=ofield.name%></th>

            <%next%>
            <th>Hospital Unit</th>
            <%Do while not objRS1.EOF

            PatUnit = ""
            patno = ""
            patno = "U" & Replace(objRS1("HospitalNum"),"-","")
             Set objRS3 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&patno&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
                                If Not objRS3.EOF Then

                                PatUnit = objRS3("Unit")
                                End If

                                objRS3.Close
			                    Set objRS3 = Nothing


            PersonCounter = PersonCounter+1
			            Response.write "<tr><td>"&PersonCounter&"</td>"
            For each ofield in objRS1.Fields
            Response.write "<td>"&ofield.value & "&nbsp;</td>"
            next
            Response.write "<td>"&PatUnit&"</td>"
            objRS1.MoveNext
            Response.write "</tr>"
            Loop%>

             </table>

             <%'Close and dereference database objects
            objRS1.Close
            Set objRS1 = Nothing
end if %>



					<%oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing%>

<br>CONFIDENTIAL:  This document has been created as part of a Quality Improvement Work Product at the University of Washington
Medical Center under the Protection of RCW 4.24.250 & 70.41.200(3). NOT FOR PLACEMENT IN PATIENT'S CHART.
					</p>
	</body>

</html>

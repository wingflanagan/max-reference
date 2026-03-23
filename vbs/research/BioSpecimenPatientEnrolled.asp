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
					Dim objParm1
					Dim objRS1
					Dim objRS3
					Dim strSQL3
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim i
					Dim PersonCounter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select d.PatientID,r.* from max_adm.listBioSpecimenPatientEnrolled r,PatientDemographic d WHERE r.HospitalNum = d.HospitalNum"
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by [ConsentV5] desc,[ConsentV6.2] desc,[ConsentV6.3] desc,[ConsentV6.4] desc,[ConsentV6.5] desc, [ConsentV6.6] desc, [ConsentV7.0] desc, [ConsentV8.0] desc , [ConsentV9.0] desc , [ConsentV10.0] desc , [ConsentV11.0] desc  "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Bio Specimen Patient Enrolled</font></center>
						<center><font size=+1>All Patients Log as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>#</th>
<%

PersonCounter = 0
For i = 1 to objRS1.Fields.Count -1%>
<th><a href="../research/BioSpecimenPatientEnrolled.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>

<%next%>

<%Do while not objRS1.EOF
Response.write "<tr>"%>
<td>
<%PersonCounter = PersonCounter+1
response.write PersonCounter%>
</td>
<%For i = 1 to objRS1.Fields.Count -1
	If objRS1.Fields(i).name = "HospitalNum" Then
		Response.write "<td align=center><a target=_blank href="&Session("max2Url")&"default.aspx?tab=rsrch&page=vbs/research/BioSpecimenPatient.asp&ID="&objRS1("PatientID")&"&MRN=U"&objRS1("HospitalNum")&">"&objRS1("HospitalNum")&"</a></td>"
	Else
		Response.write "<td align=center>"&objRS1.Fields(i).value & "&nbsp;</td>"
	End If
next
objRS1.MoveNext
Response.write "</tr>"
Loop%>
</table>


<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
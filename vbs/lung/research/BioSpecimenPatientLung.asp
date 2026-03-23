<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim cnt
					Dim conn_mind,conn_mindh
					Dim sql
					Dim MRN,patientId
					Dim MindRS

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

					adCmdStoredProc = 4
					adText = 200
					adParamInput = 1


					%>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from dbo.LungBioSpecimenQuery"
                    if len(Request.QueryString("ORD"))>0 then
                        strOpen = strOpen & "  order by "&Request.QueryString("ORD")&" "
                    Else
                        strOpen = strOpen & "  order by PtIDNumber "
                    End If
                    objRS1.Open strOpen , Oconn, 1, 3
                   %>


<br><center><font size=+2>UWMC Transplant Program</font></center>
							<center><font size=+1>Lung Transplant Bio Specimen</font></center>
						<center><font size=+1>Available Specimen And Medical Diagnosis as of <%=Date%> </font></center>
						<br>
						<br>

<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th>#</th>
<%
For i = 1 to objRS1.Fields.Count-1%>
  <th><a href="../research/BioSpecimenPatientLung.asp?ORD=<%=objRS1.Fields(i).name%>"><%=objRS1.Fields(i).name%></a></th>
<%Next
Do while not objRS1.EOF
  MRN = "U"&Replace(objRS1("HospitalNum"),"-","")
  patientId = objRS1("PatientID")
  cnt = cnt + 1
  Response.Write "<tr><td>"&cnt&"</td>"
  For i = 1 to objRS1.Fields.Count-1
    If objRS1.Fields(i).name = "RecCMV" Then
      Response.Write "<td>"&getLabCMV(MRN,patientId,conn_mind,conn_mindh,oConn)&"&nbsp;</td>"
    ElseIf objRS1.Fields(i).name = "RecEBVIgG" Then
      Response.Write "<td>"&getLabStatus(MRN,patientId,"EBVIGG","71",conn_mind,conn_mindh,oConn)&"&nbsp;</td>"
    ElseIf objRS1.Fields(i).name = "RecHCVAb" Then
      Response.Write "<td>"&getLabStatus(MRN,patientId,"HCABR","63",conn_mind,conn_mindh,oConn)&"&nbsp;</td>"
    ElseIf objRS1.Fields(i).name = "RecHBVcAb" Then
      Response.Write "<td>"&getLabStatus(MRN,patientId,"BCAB","62",conn_mind,conn_mindh,oConn)&"&nbsp;</td>"
    Else
      Response.write "<td>"&objRS1.Fields(i).value & "&nbsp;</td>"
    End If
  Next
  objRS1.MoveNext
  Response.write "</tr>"
Loop
objRS1.Close
Set objRS1 = Nothing
conn_mind.Close
Set conn_mind = Nothing
oConn.Close
Set oConn = Nothing%>
</table></p></body></html>
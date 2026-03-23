<%Option Explicit
Server.ScriptTimeout=0
If Request("process") = 1 Then
  Response.Write "<script language=javascript>function doProcess(){location.replace('RecHRiskDonor.asp?process=0&sortBy=" & Request("sortBy") & "');}</script>" & _
  "<body onLoad='javascript:doProcess();return false'>" & _
  "<p align=center><font face=arial size=2 color=purple><b>Please wait...</b></font><br><br>" & _
  "<img src=/vbs/images/wait.gif></p></body>"
  Response.End
End If
%>
<html>
	<head>
		<title>MAX</title>
	</head>
<body bgcolor=white style="font:10pt Arial">
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim objRSmax
					Dim MindRSApp
					Dim ApptDt
					Dim conn_mindh
					Dim conn_mind
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim MindRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim MRN
					Dim DateOfTx
					Dim CurrentDate
					Dim maxtiterdate
					Dim maxlabsdate
					Dim MindRS1
					Dim TimeFromTX
					Dim sql
					DIm objRSTest
					Dim myMail
					Dim UserRS,sortBy,nurse
					Function newstr(str)
					  newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					sortBy = Request("sortBy")
					If Len(sortBy) = 0 Then sortBy = "TxDate DESC"

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 1000

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
					conn_mind.CommandTimeout = 0

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					conn_mindh.CommandTimeout = 0

					Set UserRS = oConn.Execute("SELECT * FROM HeartEmployees WHERE Job='Nurse' and EmployeeLogin = '" &Session("user_id")& "'")
					If not UserRS.EOF then nurse = True
					UserRS.Close
					Set UserRS=Nothing

			If Request("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.listIDReviewHRD where organ = 'Heart' and  Datediff(m,TxDate,GetDate())<=18 ", oConn, 1, 3

					Do While not objRS1.EOF
						'Start building the SQL string to update  table
						strSQL = "UPDATE IDReviewHighRiskDonors SET "

						strSQL = strSQL & " OneMonthComment = '" &Cstr(newstr(Request.Form("txtOneMonthComment"&objRS1("HRID")))) & "'"
                        strSQL = strSQL & ", ThreeMonthComment = '" &Cstr(newstr(Request.Form("txtThreeMonthComment"&objRS1("HRID")))) & "'"
                        strSQL = strSQL & ", OneYearComment = '" &Cstr(newstr(Request.Form("txtOneYearComment"&objRS1("HRID")))) & "'"

						'Set the Where clause
						strSQL = strSQL & " Where (HRID =" & objRS1("HRID")&") "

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

						If Request.Form("txtRemoved"&objRS1("HRID"))=1 then

						strSQL = "DELETE FROM IDReviewHighRiskDonors WHERE HRID = " & objRS1("HRID")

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
						End IF
						objRS1.MoveNext
					Loop
					objRS1.Close
					Set objRS1 = Nothing
					Response.Redirect "RecHRiskDonor.asp?process=1&sortBy=" & sortBy
					Response.End
				End If
				%>
			<b>List of Heart Recipients of PHS Increased Risk Donors</b><br><br>
			<form action="RecHRiskDonor.asp?process=0&sortBy=<%=sortBy%>" method="post" name="frmUpdate">
			<%If nurse Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
			<Table border=1 cellpadding="1" cellspacing="0" width="100%" style="font:8pt Arial">
				<tr bgcolor=lightyellow><td><b>Remove</td>
				<td><a href="RecHRiskDonor.asp?process=1&sortBy=LastName asc,FirstName asc"><b>Patient Name</a></td>
				<td><b>MRN</td>
				<td><a href="RecHRiskDonor.asp?process=1&sortBy=TxDate desc"><b>Tx Date</a></td>
				<td><b>1-3 Months Target</td>
				<td><b>12 Months Target</td>
				<td><b>Next Appt</td></tr>
			    <%
				Set objRS = Server.CreateObject("ADODB.Recordset")
			  	objRS.Open "Select * From max_adm.listIDReviewHRD where organ = 'Heart' and Datediff(m,TxDate,GetDate())<=18 order by " & sortBy,oConn,1,3
			    Do While Not objRS.EOF
				  MRN = "U"&Replace(objRS("HospitalNum"),"-","")
				  Set MindRSApp = conn_mind.Execute("SELECT min(appt_start_dttm)" & _
                  " FROM appt_sch a,dd_code d" & _
                  " WHERE a.pat_no = '" + MRN + "'" & _
                  " AND a.appt_start_dttm > getdate()" & _
                  " AND a.rev_status = 'A'" & _
                  " AND a.appt_status = 'SCH'" & _
                  " AND a.appt_poc = d.code_value" & _
                  " AND d.attr_name = 'CAD-PV1-3.1'" & _
                  " AND upper(d.code_descr) like 'UWMC CARDI%'")
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp(0)
				  Else
				    apptDt = ""
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing %>
				  <tr valign=top>
					<td align="center"><input type=checkbox name="txtRemoved<%=objRS("HRID")%>" value=1 ></td>
					<td><%=objRS("Lastname")&", "&objRS("Firstname")%></td>
					<td><a href=<%=Session("max2Url")%>heart/default.aspx?tab=labs&page=labs.aspx&ID=<%=objRS("PatientID")%>&MRN=<%=MRN%>&app=heart target="MAXLab"><%=MRN%></a></td>
					<td><%=objRS("TxDate")%>&nbsp;</td>
					<td><table border=1 cellpadding=1 cellspacing=0 style="font:8pt Arial">
					<%getLabs MRN,objRS("PatientID"),DateAdd("ww",2,objRS("TxDate")),DateAdd("m",8,objRS("TxDate"))%>
                    </table><textarea style='font:8pt Arial' rows=2 cols=40 name="txtthreeMonthComment<%=objRS("HRID")%>" ><%=objRS("ThreeMonthComment")%></textarea></td>
					<td><table border=1 cellpadding=1 cellspacing=0 style="font:8pt Arial">
					<%getLabs MRN,objRS("PatientID"),DateAdd("m",8,objRS("TxDate")),DateAdd("m",18,objRS("TxDate"))%>
                    </table><textarea style='font:8pt Arial' rows=2 cols=40 name="txtOneYearComment<%=objRS("HRID")%>" ><%=objRS("OneYearComment")%></textarea></td>
					<td nowrap><%=apptDt%>&nbsp;</td>
				  </tr>
				  <%objRS.MoveNext
				Loop
				objRS.Close
				Set objRS = Nothing%>
			</table>
			<%If nurse Then Response.Write "<input type=submit name=btnSubmit value=Save>"%>
			</form>
			<%
Sub getLabs(MRN,patientId,begDt,endDt)
  Dim tbl,sql,rs,pLabDt
  tbl = "#RecHRiskDonor_" & Session("user_id") & "_" & patientId & "_" & Replace(Replace(Replace(Now()," ",""),":",""),"/","")
  oConn.Execute("SELECT l.LabDate,c.LabLabel,LabValue=convert(varchar(max),l.LabValue)" & _
  " INTO " & tbl & _
  " FROM LabValues l,Laboratory c" & _
  " WHERE l.PatientID = " & patientId & _
  " AND l.LabNum in (65,63,61,60,109,62,113,148,193,111,112)" & _
  " AND l.LabDate >= '" & begDt & "'" & _
  " AND l.LabDate < '" & endDt & "'" & _
  " AND Len(l.LabValue) > 0" & _
  " AND l.LabNum = c.LabNum")
  sql = "SELECT b.collect_dttm,m.mcode_label,result=isnull(convert(varchar,r.result),t.lab_result_txt)" & _
  " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
  " LEFT JOIN lab_result_txt t ON r.pat_no = t.pat_no" & _
  " AND r.lab_result_seq = t.lab_result_seq" & _
  " AND r.result is null" & _
  " AND len(t.lab_result_txt) > 0" & _
  " AND lower(t.lab_result_txt) not like '%lab ordered is the same%'" & _
  " AND lower(t.lab_result_txt) not like '%duplicate%'" & _
  " AND lower(t.lab_result_txt) not like '%cancel%'" & _
  " AND lower(t.lab_result_txt) not like '%correction%'" & _
  " AND t.lab_result_txt_order = 0" & _
  " AND t.note_no = 0" & _
  ",mcode m" & _
  " WHERE i1.id = '" & MRN & "'" & _
  " AND i1.ent_id = i2.ent_id" & _
  " AND i2.id = b.pat_no" & _
  " AND b.collect_dttm >= '" & begDt & "'" & _
  " AND b.collect_dttm < '" & endDt & "'" & _
  " AND b.result_status = 'F'" & _
  " AND b.pat_no = r.pat_no" & _
  " AND b.lab_batt_seq = r.lab_batt_seq" & _
  " AND r.test_mcode_seq = m.mcode_seq" & _
  " AND m.mcode in ('H12ER','HCABR','HCABRX','HBAG','BSAB','IUAB','BCAB','HBVPQR','HBVQR','HCQNR','HRRSLT','HAGAB','H1WR','HEAG','HEAB')"
  Set rs = conn_mind.Execute(sql)
  Do While Not rs.EOF
    If Len(rs(2)) > 0 Then oConn.Execute("INSERT INTO " & tbl & " VALUES('" & rs(0) & "','" & rs(1) & "','" & rs(2) & "')")
	rs.MoveNext
  Loop
  rs.Close
  Set rs = Nothing
  Set rs = conn_mindh.Execute(sql)
  Do While Not rs.EOF
    If Len(rs(2)) > 0 Then oConn.Execute("INSERT INTO " & tbl & " VALUES('" & rs(0) & "','" & rs(1) & "','" & rs(2) & "')")
	rs.MoveNext
  Loop
  rs.Close
  Set rs = Nothing
  Set rs = oConn.Execute("SELECT * FROM " & tbl & " ORDER BY LabDate desc,LabLabel")
  Do While Not rs.EOF
    If rs(0) <> pLabDt Then Response.Write "<tr><td colspan=2 align=center bgcolor=lightblue>" & rs(0) & "</td></tr>"
    Response.Write "<tr valign=top><td nowrap>" & rs(1) & "</td><td>" & rs(2) & "</td></tr>"
    pLabDt = rs(0)
	rs.MoveNext
  Loop
  rs.Close
  Set rs = Nothing
  oConn.Execute("DROP TABLE " & tbl)
End Sub
					oConn.Close
					Set oConn = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
					%>
	</body>
</html>
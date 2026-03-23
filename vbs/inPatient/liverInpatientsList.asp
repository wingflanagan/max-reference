<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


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
					Dim donorflag
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim objRS7
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim ISReviewer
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
					Dim patno
					Dim CalculINR
					Dim tatyana
					Dim conn_tatyana
					Dim note
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim objRSU
					Dim AuthReviewID
					Dim objRSNC
					AuthReviewID=""
					Dim sql
					Dim MindRSTest
					DIm objRSTest
					Dim UserRS1
					Dim UserRS
					Dim maxcollectdate
					Dim myMail
					Dim UserNC
					Dim MRN
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					 Server.ScriptTimeout = 180

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1



%>

				<td valign="top" width="597">
<%


					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>Liver Transplant Program - Patients In House</b><br /> As of <%=Now()%></font></td>
					</tr>
			</table>
		    <br /><br />
            <%Set objRS = Server.CreateObject("ADODB.Recordset")
			objRS.Open "Select * From qLiverInPatient ORDER BY AdmitDate DESC" , oConn, 1, 3%>


			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				        <td width="10%" bgcolor="#dbdbdb" align="center">Patient </td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Admit on</td>
						<td width="10%" bgcolor="#dbdbdb" align="center">Patient Type</td>
						<td width="7%" bgcolor="#dbdbdb" align="center">RN</td>
						<td width="13%" bgcolor="#dbdbdb" align="center">Admit Reason</td>
						<td width="13%" bgcolor="#dbdbdb" align="center">Current Immuno Maintenance Plan</td>
						<td width="16%" bgcolor="#dbdbdb" align="center">Last Immuno. Level</td>
						<td width="21%" bgcolor="#dbdbdb" align="center">Immuno Meds/Discharge Comments</td>

			<%Do While not objRS.EOF
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Workup LEFT OUTER JOIN Employees ON dbo.Workup.NurseCoordID = dbo.Employees.EmployeeID Where PatientID="&objRS("PatientID")&" and Status <> 'Inactive' and (organ = 'Liver' or organ = 'Intestine') order by ReferralDate Desc" , oConn, 1, 3

                        Set objRS2 = Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select * from ImmunoMaintPlan Where (PatientID =" &objRS("PatientID")&")  order by LastMaintDate desc", oConn, 1, 3

                         Set objRS3 =  Server.CreateObject("ADODB.Recordset")
		                 objRS3.Open "Select* from Immunosup where (PatientID =" &objRS("PatientID")&") and (StartDate <= '"&Now()&"') and (StopDate is NULL or StopDate > '"&Now()&"')", oConn, 1, 3

		                MRN = "U" & Replace(objRS("HospitalNum"),"-","")

		                maxcollectdate="1/1/1900"

		                sql = "SELECT maxDt=isnull(max(b.collect_dttm),'1/1/1900')" & _
		                " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		    " LEFT JOIN lab_result_txt t" & _
            		    " ON r.pat_no = t.pat_no" & _
            		    " AND r.lab_result_seq = t.lab_result_seq" & _
            		    " AND t.lab_result_txt_order = 0" & _
            		    " AND t.note_no = 0" & _
            		    " AND t.lab_result_txt not like '%Cancelled%'" & _
            		    " AND t.lab_result_txt not like '%Canceled%'" & _
            		    " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		    " mcode m" & _
            		    " WHERE i1.id = '" & MRN & "'" & _
            		    " AND i1.ent_id = i2.ent_id" & _
            		    " AND i2.id = b.pat_no " & _
            		    " AND b.pat_no = r.pat_no" & _
            		    " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		    " AND m.mcode in ('FK506','TACRO','CSPR','CSA','SIROL','MPA') "& _
            		    " AND r.test_mcode_seq = m.mcode_seq"& _
            		    " AND b.collect_dttm <= '" &now() & "'" & _
            		    " AND b.collect_dttm >= '" &objRS("AdmitDate") & "'"
            		    Set mindRS = conn_tatyana.Execute(sql)
		                maxcollectdate = mindRS("maxDt")
		                MindRS.Close
					    Set MindRS = Nothing

		If maxcollectdate<>"1/1/1900" then
			            sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=r.result ,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('FK506','TACRO','CSPR','CSA','SIROL','MPA') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" AND b.collect_dttm = '" &maxcollectdate& "'"

            		 Set objRS4 = conn_tatyana.Execute(sql)

           End If
		 %>

				<TR><%
							If objRS("PatientType")="Donor" Then
							  donorFlag = "&donor=1"
							Else
							  donorFlag = ""
							End If%>
						<TD align="center"><font size=-2><%=objRS("LastName")%>, <%=objRS("FirstName")%><br /><%=MRN%></TD>
						<TD align="center"><font size=-2><%=objRS("AdmitDate")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("PatientType")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%If not objRS1.EOF then	response.write objRS1("EmployFName")%> &nbsp; </TD>
						<TD align="center"><font size=-2><%=objRS("Reason")%> &nbsp; </TD>
						<TD align="center"><font size=-2>
						<%if not objRS2.EOF then %>
						<%=objRS2("MaintPlanName")%> <br /><%=objRS2("Med1")&" Goal: "&objRS2("Med1Goal")%><%If Len(objRS2("Med2"))>0 then response.write "<br>"&objRS2("Med2")&" Goal: "&objRS2("Med2Goal")%><br /><%If Len(objRS2("Med3"))>0 then response.write "<br>"&objRS2("Med3")&" Goal: "&objRS2("Med3Goal")%>
						<%end If %>
							&nbsp; </TD>
						<td align="center"><font size=-2>
						<% If maxcollectdate<>"1/1/1900" then %>
						<i><%=objRS4("collect_dttm") %>

						<%Do While not objRS4.EOF %>
						<br /><%=objRS4("code") %>: <%if len(objRS4("result"))>0 then response.write Round(objRS4("result"),2)%> <%=objRS4("result_txt")%></i>
						<%objRS4.MoveNext
				            Loop %>
						<%end if %>
						&nbsp;</td>

						<TD ><font size=-2>
						    <table>


						    <%Do While not objRS3.EOF %>
						    <tr><td><font size=-2>	<%=objRS3("Immuno")%></td>

						        <td ><font size=-2><%=objRS3("Dose")%></td>
							   <td> <font size=-2><%=objRS3("Frequency")%></td>

						    </tr>
						    <%objRS3.MoveNext
				            Loop %>

				            </table>
						<br />Comment:<br /><%=objRS("CheckOutNote")%>

						</TD>

							 </TR>
							<%objRS.MoveNext
						objRS1.Close
					    Set objRS1 = Nothing
					    objRS2.Close
					    Set objRS2 = Nothing
					    objRS3.Close
					    Set objRS3 = Nothing

					    If maxcollectdate<>"1/1/1900" then
					    objRS4.Close
					    Set objRS4 = Nothing
					    End If

						Loop%>
						</table>


			<%		objRS.Close
					 Set objRS = Nothing
					oConn.Close
					Set oConn = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>



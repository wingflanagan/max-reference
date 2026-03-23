<%Option Explicit%>
<html>
	<body bgcolor=white style="font:10pt Arial">
					<%
					Dim conn_max,conn_mind,rs,rs1,rs2,MRN,meds
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					Set rs = conn_max.Execute("SELECT t.TxID,t.PatientID,d.HospitalNum,d.LastName,d.FirstName,d.DOB,t.TxDate,t.AdmitDate,w.Organ,p.PrimDx,p.PrimDxSpecify,a.UPIN" & _
					" FROM LungTransplants t,PatientDemographic d,PreTxLungClinical p,WorkupLung w LEFT JOIN LungAttendings a ON w.SurgeonUPIN = a.UPIN" & _
					" WHERE t.TxID = " & Request("TxID") & _
					" AND t.PatientID = d.PatientID" & _
					" AND t.ReferralID = p.ReferralID" & _
					" AND p.ReferralID = w.ReferralID")
					If Not rs.EOF Then
						MRN = "U"&Replace(rs("HospitalNum"),"-","")
						%>
						<form action="LetterRxMedicare.asp?ID=<%=Request("ID")%>" method=post name=frmDisplay ID="Form1">
						<input type="hidden" name="Action" value="Update" ID="Hidden2">
						<input type="hidden" name="TxID" value=<%=Request("TxID")%>>
						<table style="font:10pt Arial" cellpadding=1 cellspacing=0>
						<tr><td width=60%></td><td><img src=UWMedicine.gif></td></tr>
						<tr><td></td><td><b>Department of Surgery</b></td></tr>
						<tr><td></td><td><b>Lung Transplant Program</td></tr>
						<tr valign=top><td><%=FormatDateTime(Date,1)%></td><td>University of Washington Medical Center
						<br>1959 NE Pacific Street<br>Box 356175<br>Seattle, WA 98195
						<br>Phone: 206-598-5277<br>Fax: 206-598-3425</td></tr>
						</table>
						<br>
						<br>Re: Medicare request for Transplant documentation and need for immunosuppressive therapy
						<br>
						<br><b>Patient Name: </b><%=rs("FirstName")&" "& rs("LastName")%>
						<br><b>DOB: </b><%=rs("DOB")%>
						<br><b>Medicare #: </b>
						<%Set rs1 = Server.CreateObject("ADODB.Recordset")
						rs1.Open "Select MedicareNum From Insurance Where PatientID="&Request("ID")&" and Inactive=0 and Len(MedicareNum)>0" , conn_max, 1, 3
						if not rs1.EOF then response.write rs1("MedicareNum")
						rs1.Close
						Set rs1 = Nothing%>
						<br>
						<br>To Whom It May Concern:
						<br>
						<br>I am writing to provide confirmation for the need for life-long treatment with the immunosuppressant drug required for the prevention of lung graft rejection.
						<br><br>
						<li><b>Transplant Organ: </b><%=rs("Organ")%></li>
						<li><b>ICD-10: </b>Z94.2</li>
						<li><b>Transplant Facility: </b>University of Washington Medical Center</li>
						<li><b>Transplant Date: </b><%=rs("TxDate")%></li>
						<li><b>Discharge Date: </b>
					    <%Set rs1 = conn_mind.Execute("SELECT disch_dt FROM sv_ip" & _
						" WHERE pat_no = '" & MRN & "'" & _
						" AND convert(date,sv_dt) = convert(date,'" & rs("AdmitDate") & "')")
					    If Not rs1.EOF Then
					    	Response.Write rs1("disch_dt")
					    Else
					    	Response.Write "<FONT COLOR=red>(Not found in ORCA.  Admit Date "&rs("AdmitDate")&" incorrect on <I>Transplant/Logistic Data</i> screen.)</FONT>"
					    End If
						rs1.Close
						Set rs1 = Nothing%>
						<li><b>Diagnosis: </b><%=rs("PrimDx")&" "&rs("PrimDxSpecify")%></li>
						<li><b>Medication Prescribed: </b>
						<%If Request("Action") = "Update" Then%>
							<%If Len(Request("txtPostMeds"))>0 then response.Write Replace(Request("txtPostMeds"),vbCrLf,"<BR>")&"<br>"%>
						<%Else%>
							<%Set rs1 = conn_max.Execute("SELECT * FROM immunosup" & _
            				" WHERE PatientID = " & Request("ID") & _
            				" AND isnull(StopDate,'') = ''" & _
            				" ORDER BY StartDate desc,Immuno")
							Do Until rs1.EOF
								If Len(meds) > 0 Then meds = meds & vbCrLf
								meds = meds & rs1("Immuno")&" started "&rs1("StartDate")&" at "&rs1("Dose")&" "&rs1("Frequency")
  								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing%>
							<br><textarea rows=6 cols=70 name="txtPostMeds" style="font:10pt Arial"><%=meds%></textarea>
						<%End If%>
						</li>
						<li><b>Duration of Condition: </b>Indefinite</li>
						<li><b>Prognosis: </b>
						<%If Request("Action") = "Update" Then
							Response.Write Request("prog")
						Else%>
							<input type=radio name=prog value="Good">Good
							<input type=radio name=prog value="Fair">Fair
							<input type=radio name=prog value="Poor">Poor
						<%End If%>
						</li>
						<li><b>Last Lung Transplant Clinic Visit: </b>
					    <%Set rs1 = conn_mind.Execute("SELECT sv_dt=convert(date,s.sv_dt)" & _
  						" FROM sv s,dd_code c" & _
  						" WHERE s.pat_no = '" & MRN & "'" & _
  						" AND s.clinic_cd = c.code_value" & _
  						" AND c.attr_name = 'CAD-PV1-3.1'" & _
  						" AND c.code_descr like '%UW Medicine PULMONARY%'" & _
  						" ORDER BY s.sv_dt desc")
					    If Not rs1.EOF Then Response.Write rs1("sv_dt")
						rs1.Close
						Set rs1 = Nothing%>
						<li><b>Last Labs: </b>
						<%
						Set rs1 = conn_mind.Execute("SELECT code=trim(test_mcode),LabValue=result,LabDate=collect_dttm FROM vw_lab_batt_result_mcode" & _
						" WHERE pat_no = '" & MRN & "' Order by LabDate desc")
					    Set rs2 = conn_max.Execute("Select LabDate, LabFrom From LabValues Where PatientID="&Request("ID")&"  order by LabDate desc")
                        If not rs1.EOF and not rs2.EOF then
                            If rs1("LabDate")>rs2("LabDate") then
						    	response.write rs1("LabDate")
						    Else
						    	response.write rs2("LabDate")
						    End If
						Elseif not rs1.EOF then
						     response.write rs1("LabDate")
						Elseif not rs2.EOF then
						     response.write rs2("LabDate")
						End IF
						rs1.Close
						Set rs1 = Nothing
						rs2.Close
						Set rs2 = Nothing%>
						</li>
						<br><br>Sincerely,
						<br>
						<%If Request("Action") = "Update" Then
							Response.Write Request("Attending") & ", MD"
						Else%>
							<select name=Attending>
							<option>---- Select ----</option>
							<%Set rs1 = conn_max.Execute("Select FullName,UPIN FROM LungAttendings where Surgeon <> 1 And Inactive=0 ORDER BY FullName")
							Do Until rs1.EOF
								Response.Write "<option"
								If rs1("UPIN") = rs("UPIN") Then Response.Write " selected"
								Response.Write ">" & rs1("FullName") & "</option>"
  								rs1.MoveNext
							Loop
							rs1.Close
							Set rs1 = Nothing%>
							</select>
						<%End If%>
					    <br>University of Washington Medical Center
					    <br>Lung Transplant Program
						<br>Box 356175
						<br>Seattle, WA 98195
						<%If Request("Action") <> "Update" Then Response.Write "<p/><input type=submit name=btnSubmit value='Print Preview'>"%>
						</form>
					<%
					End If
					rs.Close
					Set rs = Nothing
					conn_max.Close
					Set conn_max = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					%>
	</body>
</html>
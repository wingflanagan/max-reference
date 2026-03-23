<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim oConn
					Dim objCmd1
					Dim strValues
					Dim note
					Dim objParm1
					Dim datedisplay
					Dim MRN
					Dim sql
					Dim strSQL
					Dim conn_mind
					Dim strSQL1
					Dim objRS1
					Dim objRS3
					Dim MindRS
					Dim objRS4
					Dim objRS5
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objREmploy
				    Dim patno,rs,rsm,labDt,labPanel
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                   
                    adCmdText = 1

                    Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "LetterPatient"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "IDReferral"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("Referral")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
					%>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				<%
						note = "<html>"
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.ListReferringMD Where ReferralID="&Request.QueryString("Referral")&" ", oConn,1 , 3

						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FName")&" "& objRS("LName")
						if Len(objRS("Prefixe"))>0 then 
						note = note &", "&objRS("Prefixe")
						else 
						note = note &", MD"
						End If
						if len(objRS("Address1"))>0 then 
						note = note &"<br>"&objRS("Address1")
						End If
						if len(objRS("Address2"))>0 then 
						note = note &"<br>"&objRS("Address2")
						End If
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "&objRS("FName")&" "& objRS("LName")
						if Len(objRS("Prefixe"))>0 then 
						note = note &", "&objRS("Prefixe")
						 else
						note = note &", MD"
						End If
						note = note &"<br>"
						note = note &"<br>"
						
					   note = note &"<br>"
					    
					           
                       Dim maxlabsdate
                        maxlabsdate=""
                          MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

                     sql = "SELECT maxDt=isnull(max(b.collect_dttm),'1/1/1900')" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"

					  		
                   
                         Set mindRS = conn_mind.Execute(sql)
		                maxlabsdate = mindRS("maxDt")
	            
					    Set mindRS = Nothing

						note = note &"<br>Your patient "&objRS1("Firstname")&" "&objRS1("Lastname")&" (DOB: "&objRS1("DOB")&") has resulted laboratory values dated "&FormatDateTime(maxlabsdate,2)&" at the University of Washington Medical Center:"
						note = note &"<br>"

                        						
						getLabs()
                 
						
                        note = note &"<br>For remaining lab results please contact Lab Referrence Services by phone at 206-685-6066, by fax request at 206-685-6046."
						
						note = note &"<br>"
						note = note &"<br>"

						note = note &"<br>Sincerely,"
						note = note &"<br>"

						note = note &"<br>"
						note = note &"<br>Transplant Team"
						note = note &"<br>University of Washington Kidney Transplant Program"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS1("HospitalNum")&"); DOB: "&objRS1("DOB")

					
					   
					   
					   
					   
						note = note & "</html>"

	response.write note
					    

                    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					objRS.Close
					Set objRS = Nothing
					

								 
				   conn_mind.Close
	                Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing

					Sub getLabs()
							sql = "SELECT DISTINCT LabDate=b.collect_dttm,LabPanel=mb.mcode_label,LabTest=mr.mcode_label,Units=test_units,ref_range,LabValue=r.result,LabValueTxt=trim(isnull(t.lab_result_txt,''))" & _
							" FROM pat_id i1,pat_id i2,lab_batt b,mcode mb,lab_result r LEFT JOIN lab_result_txt t" & _
							" ON r.pat_no = t.pat_no" & _
							" AND r.lab_result_seq = t.lab_result_seq" & _
							" AND t.lab_result_txt_order = 0" & _
							" AND t.note_no = 0," & _
							" mcode mr" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = b.pat_no" & _
							" AND b.collect_dttm between dateadd(d,-7,'"&maxlabsdate&"') and dateadd(d,1,'"&maxlabsdate&"')" & _
							" AND b.result_status not in ('P','X')" & _
							" AND b.batt_mcode_seq = mb.mcode_seq" & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.test_mcode_seq = mr.mcode_seq" & _
							" ORDER BY LabDate desc,LabPanel,LabTest"
							Set rsm = conn_mind.Execute(sql)
                            If Not rsm.EOF Then
                            	note = note & "<br><b>Current Labs</b><br>" & _
                            	"<table border=1 cellpadding=2 cellspacing=0 width='100%' style='font:8pt Arial'>" & _
                            	"<tbody>"
                            End If
                            Do While Not rsm.EOF
								If labDt <> rsm("LabDate") Then
                                	labDt = rsm("LabDate")
                                	note = note &"<tr style='font:9pt Arial'><td colspan=3 align=center><b>"&labDt&"</td></tr>" & _
                                	"<tr style='font:9pt Arial'><td width='20%' ><b>Panel/Test</td><td width='70%'><b>Result</td><td width='10%'><b>Ref. Range</td></tr>"
								End If
								If labPanel <> rsm("LabPanel") Then
                                	labPanel = rsm("LabPanel")
                                	note = note &"<tr><td colspan=3><b>"&labPanel&"</td></tr>"
								End If
								If Len(rsm("LabValue")) > 0 Then
									note = note &"<tr><td >&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td >"&Round(rsm("LabValue"),2)&" "&rsm("Units")&"</td>"
									note = note &"<td >"&rsm("ref_range")&"</td></tr>"
								ElseIf Len(rsm("LabValueTxt")) > 0 Then
									note = note &"<tr><td >&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td >"&rsm("LabValueTxt")&"</td>"
									note = note &"<td >&nbsp;</td></tr>"
								End If
								rsm.MoveNext
							Loop
							note = note & "<tbody><tfoot><tr><td colspan=3><i>Patient: "&objRS1("FirstName")&" "& objRS1("LastName")&"; DOB:"&objRS1("DOB")&"; U"&objRS1("HospitalNum")&"</i></td></tr></tfoot></table>"

					    	Set rs = oConn.Execute("SELECT * FROM qLabValues" & _
					    	" WHERE PatientID = " & Request.QueryString("ID") & _
					    	" AND LabDate = '" & maxlabsdate & "'")
							If Not rs.EOF Then
							    note = note & "<br><b>Outside Labs</b><br>" & _
                                "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" & _
                                "<tr style='font:9pt Arial'><td colspan=2 align=center><b>"&maxlabsdate&"</td></tr>" & _
                                "<tr style='font:9pt Arial'><td><b>Test</td><td><b>Result</td></tr>"
                            End If
							Do While Not rs.EOF
								note = note &"<tr><td>"&rs("LabType")&"</td>"
								If ISNumeric(rs("LabValue")) Then
									note = note &"<td >"&Round(rs("LabValue"),2)&"</td></tr>"
								Else
									note = note &"<td >"&rs("LabValue")&"</td></tr>"
								End If
								rs.MoveNext
							Loop
							note = note & "</table>"
					End Sub
					%>
					</p>

	</body>

</html>

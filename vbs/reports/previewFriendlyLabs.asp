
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
					Dim datedisplay
					Dim strValues
					Dim patno
					Dim sql
					Dim objParm1
					Dim strSQL
					Dim strSQL1
					Dim objRS1
					Dim note
					Dim MRN
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim adVarChar
					Dim adDate
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim conn_mind
					Dim conn_mindh
					Dim adParamInput
					Dim mcodes
					
					Dim rs,rsm, rsmh,labDt,labPanel
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

				
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					
                    adCmdText = 1
                    
                    Set objRS = Server.CreateObject("ADODB.Recordset")
					    strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					    objRS.Open strSQL, oConn,1 , 3

                    %>
                    
                    <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")&" "&objRS("MiddleName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>
					
					<%

						note = "<html>"
						
                        mcodes = "'ALB'"
											    
                        Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
						Set conn_mindh = Server.CreateObject("ADODB.Connection")
					    conn_mindh.Open Session("conn_mindh")
					
					    Set objRS2 = oConn.Execute("SELECT mcode FROM LabCode WHERE LabNum > 0")
					    Do While Not objRS2.EOF
					        mcodes = mcodes &",'"&objRS2("mcode")&"'"
					        
					    objRS2.MoveNext
					    Loop    
                        
					    objRS2.Close
					    Set objRS2 = Nothing
					    
				
					
						MRN = "U" & Replace(objRS("HospitalNum"),"-","")

						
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
							" AND mr.mcode in ("& mcodes &")" & _
							" AND b.collect_dttm between '"&Request.QueryString("DStart")&"' and dateadd(d,1,'"&Request.QueryString("DEnd")&"')" & _
							" AND b.result_status not in ('P','X')" & _
							" AND b.batt_mcode_seq = mb.mcode_seq" & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.test_mcode_seq = mr.mcode_seq" & _
							" ORDER BY LabDate desc,LabPanel,LabTest"
							
							Set rsm = conn_mind.Execute(sql)
							Set rsmh = conn_mindh.Execute(sql)
							
							adVarChar = 200
					        adInteger = 3
					        adDate = 7
					        
                    Set objRS1 = Server.CreateObject("ADODB.Recordset")

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000
        				
        			'Our LabValueTxt or result field
        				objRS1.Fields.Append "LabValueTxt", adVarChar, 2000	
        			
        			'Our ref_range or result field
        				objRS1.Fields.Append "ref_range", adVarChar, 2000	
        			        				
        			'Our Units or result field
        				objRS1.Fields.Append "Units", adVarChar, 2000	
        				
        			'Our LabFrom or result field
        				objRS1.Fields.Append "LabFrom", adVarChar, 2000		

					'Our LabTest field
        				objRS1.Fields.Append "LabTest", adVarChar, 2000
        				
        				'Our LabTest field
        				objRS1.Fields.Append "LabPanel", adVarChar, 2000

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Open the recordset
					objRS1.Open
                    
                    'Loop through the recordset rsm adding each record to the objRS1
					Do While Not rsm.EOF
					    
					            'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		If Len(rsm("LabValue"))>0  Then
     					  		objRS1("LabValue") = rsm("LabValue")
     					  		Else
     					  		objRS1("LabValue") = ""
     					  		End If
     					  		If Len(rsm("LabValueTxt"))>0  Then
     					  		objRS1("LabValueTxt") = rsm("LabValueTxt")
     					  		Else
     					  		objRS1("LabValueTxt") = ""
     					  		End If
     					  		objRS1("LabFrom") = "UWMC"
							    objRS1("LabTest") = rsm("LabTest")
							    objRS1("LabPanel") = rsm("LabPanel")
							    If Len(rsm("ref_range"))>0 then
							    objRS1("ref_range") = rsm("ref_range")
							    Else
							    objRS1("ref_range") = ""
							    End If
						    	objRS1("LabDate") = rsm("LabDate")
						    	If Len(rsm("Units"))>0 then
						    	objRS1("Units") = rsm("Units")
						    	Else
						    	objRS1("Units") = ""
						    	End If
						    	objRS1.Update
        				
					rsm.MoveNext
					Loop
					
					'Loop through the recordset rsmh adding each record to the objRS1
					Do While Not rsmh.EOF
					             'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		If Len(rsmh("LabValue"))>0  Then
     					  		objRS1("LabValue") = rsmh("LabValue")
     					  		Else
     					  		objRS1("LabValue") = ""
     					  		End If
     					  		If Len(rsmh("LabValueTxt"))>0  Then
     					  		objRS1("LabValueTxt") = rsmh("LabValueTxt")
     					  		Else
     					  		objRS1("LabValueTxt") = ""
     					  		End If
     					  		objRS1("LabFrom") = "HMC"
							    objRS1("LabTest") = rsmh("LabTest")
							    objRS1("LabPanel") = rsmh("LabPanel")
						    	objRS1("LabDate") = rsmh("LabDate")
						    	If Len(rsmh("ref_range"))>0 then
							    objRS1("ref_range") = rsmh("ref_range")
							    Else
							    objRS1("ref_range") = ""
							    End If
						    	If Len(rsmh("Units"))>0 then
						    	objRS1("Units") = rsmh("Units")
						    	Else
						    	objRS1("Units") = ""
						    	End If
						    	objRS1.Update
					rsmh.MoveNext
					Loop		
					
					
					Set rs = oConn.Execute("SELECT * FROM qLabValues" & _
					    	" WHERE PatientID = " & Request.QueryString("ID") & _
					    	" AND LabDate between '" & Request.QueryString("DStart") & "' and '" & DateAdd("d",1,Request.QueryString("DEnd")) & "' ORDER BY LabDate desc, LabNum ")
					
					'Loop through the recordset rs adding each record to the objRS1
					Do While Not rs.EOF
					             'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		If Len(rs("LabValue"))>0  Then
     					  		objRS1("LabValue") = rs("LabValue")
     					  		Else
     					  		objRS1("LabValue") = ""
     					  		End If
     					  		objRS1("LabValueTxt") = ""
     					  		objRS1("LabFrom") = "External Lab: "&rs("LabFrom")
							    objRS1("LabTest") = rs("LabType")
							    objRS1("LabPanel") = rs("LabCat")
						    	objRS1("LabDate") = rs("LabDate")
						        objRS1("ref_range") = ""
							    objRS1("Units") = ""
						    	objRS1.Update
					rs.MoveNext
					Loop				
							
						objRS1.Sort = "LabDate desc,LabPanel,LabTest "
                            
                            If Not objRS1.EOF Then
                            	note = note & "<br><b>Laboratory Results from " &Request.QueryString("DStart")&" to "&Request.QueryString("DEnd")&"</b>"& _
                            	"<table border=1 cellpadding=2 cellspacing=0 width='100%' style='font:8pt Arial'>"
                            End If
                            Do While Not objRS1.EOF
								If labDt <> objRS1("LabDate") Then
                                	labDt = objRS1("LabDate")
                                	note = note &"<tr style='font:9pt Arial'><td colspan=3 align=center><b>"&labDt&"</b><br>from "&objRS1("LabFrom")&"</td></tr>" & _
                                	"<tr style='font:9pt Arial'><td width='20%'><b>Panel/Test</td><td width='70%'><b>Result</td><td width='10%'><b>Ref. Range</td></tr>"
								End If
								If labPanel <> objRS1("LabPanel") Then
                                	labPanel = objRS1("LabPanel")
                                	note = note &"<tr><td colspan=3><b>"&labPanel&"</td></tr>"
								End If
								If Len(objRS1("LabValue")) > 0 Then
									note = note &"<tr><td >&nbsp;&nbsp;&nbsp;"&objRS1("LabTest")&"</td>"
									If IsNumeric(objRS1("LabValue")) then
									note = note &"<td >"&Round(objRS1("LabValue"),3)&" "&objRS1("Units")&"</td>"
									Else
									note = note &"<td >"&objRS1("LabValue")&" "&objRS1("Units")&"</td>"
									End if
									note = note &"<td >"&objRS1("ref_range")&"</td></tr>"
								ElseIf Len(objRS1("LabValueTxt")) > 0 Then
									note = note &"<tr valign=top><td >&nbsp;&nbsp;&nbsp;"&objRS1("LabTest")&"</td>"
									note = note &"<td>"&objRS1("LabValueTxt")&"</td>"
									note = note &"<td>&nbsp</td></tr>"
								End If
								objRS1.MoveNext
							Loop
							note = note & "</table>"
					    			
				            note = note & "</html>"

                              response.write note
					

				'Close and dereference database objects

                    'Close and dereference database objects
					rs.Close
					Set rs = Nothing
					rsm.Close
					Set rsm = Nothing
					rsmh.Close
					Set rsmh = Nothing
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
									
									
				 
					conn_mind.Close
	                Set conn_mind = Nothing
	                conn_mindh.Close
	                Set conn_mindh = Nothing
					oConn.Close
					Set oConn = Nothing%>
					</p>

	</body>

</html>



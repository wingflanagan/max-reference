<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

	<body bgcolor=white>
		
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim strSQL5
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim objCmd
					Dim oConn
					Dim oRSA
					Dim oRS1
					Dim sqltextA
					Dim oRS
					Dim oRS2
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim objRSext
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim MindRS
					Dim MindRSh
					Dim sql
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim hmcDate
					Dim hmcResult
					Dim extDate
					Dim extResult
					Dim uwDate
					Dim labsdate
					Dim labsresult
					Dim uwResult
					Dim MRN
					Dim conn_mind
					Dim conn_mindh
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
									
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
							
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
	

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qpagePatientInfoReferral"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					MRN = "U" & Replace(objRS("HospitalNum"),"-","")
					
					%>
					
					<center><font face="calibri" size="+1"><b>UNOS DELISTING FORM: LIVER TRANSPLANT</b></font>
					</center>
	<%if not IsDate(objRS("CutTime")) or IsNull(objRS("CutDate"))  then %>		
	
	<p><center><font color="red">FORM CANNOT DISPLAY, PLEASE CONTACT TRANSPLANT SURGEON/SURGERY FELLOW TO COMPLETE CUT DATE/TIME IN MAX TRANSPLANT/LOGISTIC SECTION</font></center></p>
	
	<%else %>		
										
					<form action=UNOSDelistingForm.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString ("ID")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<p>
					
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					    <td>
					        <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					        <tr><td width="10%"><b>NAME: </td>
					            <td width="40%"><%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></td>
					            <td width="10%"><b>DOB: </td>
					            <td width="40%"><%=objRS("DOB")%></td>
					        </tr>
					        <tr>    
					            <td><b>MRN: </td>
					            <td><%=objRS("HospitalNum")%></td>
					            <td><b>SSN: </td>
					            <td><%=objRS("SSN")%></td>
					        </tr>
					       
					       
					       </table>
					    </td>
					</tr>
					</table>
					<br />
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr><td bgcolor="#dbdbdb"><b>TRANSPLANT LOGISTICS</b></td></tr>
					<tr>
					    <td>
					        <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					       
					        <tr><td colspan="2"><b>Removal Code: </b>
					        <%if InStr(objRS("LiverType"),"Living")>0 then%>
					        15 Living Donor tx, removed by transplanting center
					        <%else %>
					        4 Deceased Donor tx, removed by transplanting center
					        <%end if %>
					        </td>
					        </tr>
					         <tr><td colspan="2"><b><%if len(objRS("LiverType"))=0 then response.write "<font color=red>" %>Transplant Procedure Type: </b><%=objRS("LiverType") %>
					        </td>
					        </tr>
					        <tr>
					            <td width="50%"><font size="-1" ><b><%if len(objRS("TxDate"))=0 then response.write "<font color=red>" %>Transplant Date: </b><%=objRS("TxDate")%></td>
					            <td width="50%"><font size="-1" ><b><%if (len(objRS("LCadaverUNOSID"))=0 or IsNull(objRS("LCadaverUNOSID"))) and (len(objRS("LLivingUNOSID"))=0 or IsNull(objRS("LLivingUNOSID"))) then response.write "<font color=red>" %>UNOS ID: </b><%=objRS("LCadaverUNOSID")&" "&objRS("LLivingUNOSID")%></td>
					        </tr>
					         <tr>
					            <td ><b>Cut Date: </b><%=objRS("CutDate")%></td>
					            <td><b>Cut Time: </b><%=objRS("CutTime")%></td>
					        </tr>
					         <tr>
					            <td ><b><%if Len(objRS("LStartAnastomDateTime"))=0 or IsNull(objRS("LStartAnastomDateTime")) then response.write "<font color=red>" %>Start of Anastomosis (Date): </b><br><%if len(objRS("LStartAnastomDateTime"))>0 then response.write FormatDateTime(objRS("LStartAnastomDateTime"),2)%></td>
					            <td><b><%if len(objRS("LStartAnastomDateTime"))=0 or IsNull(objRS("LStartAnastomDateTime")) then response.write "<font color=red>" %>Start of Anastomosis (Time): </b><br><%if len(objRS("LStartAnastomDateTime"))>0 then response.write FormatDateTime(objRS("LStartAnastomDateTime"),3)%></td>
					        </tr>
					        <tr><td colspan="2"><b><%if len(objRS("LDonorVesselUsed"))=0 then response.write "<font color=red>" %>Were extra vessels used in the transplant procedures: </b><%=objRS("LDonorVesselUsed") %><br><%If objRS("LDonorVesselUsed")="Yes" then response.write objRS("LCadaverUNOSID") %></td>
					         
					        </tr>
					        <tr><td colspan="2"><b>Did the patient receive any other organ transplant at this time: </b>
					                <table>
					                <tr><td><font size="-2"><input type=checkbox >Heart<br><input type=checkbox <%if objRS("RecipientCat")="Simultaneous Kidney Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" then Response.Write "CHECKED"%>>Kidney<br><input type=checkbox >Lung<br><input type=checkbox >Bone Marrow</td>
					                    <td><font size="-2"><input type=checkbox >Pancreas Islet<br><input type=checkbox <%if objRS("RecipientCat")="Simultaneous Pancreas Liver" or objRS("RecipientCat")="Simultaneous Pancreas Kidney Liver" then Response.Write "CHECKED"%>>Pancreas<br><input type=checkbox <%if objRS("RecipientCat")="Simultaneous Intestine Liver" then Response.Write "CHECKED"%>>Intestine</td>
					                    
					                </tr>
					                
					                </table>
					             </td>
					          </tr>
					           <tr><td colspan="2"><b>Recipient Histocompatibility Laboratory: </b> Bloodworks Northwest</td>
					        </tr>
					       </table>
					    </td>
					</tr>
					</table>
					<br />
					
					
					<table border=2 cellpadding="0" cellspacing="0" width="100%">
					<tr><td bgcolor="#dbdbdb"><b>MELD/PELD DATA COLLECTION</b></td></tr>
					<tr>
					    <td>
					        <table border="1" cellpadding="0" cellspacing="0" width="100%" style="border-collapse:collapse;">
					       				        
					        <tr>
					            <td align="center" width="33%"><font size="-1" ><b>Labs</b></td>
					            <td align="center" width="34%"><font size="-1" ><b>Values</b></td>
					            <td align="center" width="33%"><font size="-1" ><b>Date & Time</b></td>
					        </tr>
					        
					        <%set objRSext = Server.CreateObject("ADODB.Recordset") 
					        objRSext.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =7 and LabDate<= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "' order by LabDate desc " , oConn, 1, 3
					            If objRSext.EOF then
					            extDate = "1/1/1900"
					            extResult = ""
					            Else
					            extDate = objRSext("LabDate")
					            extResult= Round(objRSext("LabValue"),2)
					            End IF
					            
					            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                        " AND l.test_mcode ='CRE' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate) And CDate(uwDate) > CDate(extDate) Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate) And CDate(hmcDate) > CDate(extDate) Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                        Else
		                          labsdate = extDate
		                          labsresult = extResult
		                        End If
					            
					             %>
					         <tr>
					            <td ><b>Serum Creatinine</td>
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					        </tr>
					        <%MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing 
                            objRSext.Close
                            Set objRSext = Nothing %>
                            
                             <tr><td colspan="3"><b><%if len(objRS("Dialysis"))=0 or objRS("Dialysis")="Unk" then response.write "<font color=red>" %>Had dialyzed twice, or 24 hours of CVVHD, within a week prior to the serum creatinine test: </b><%=objRS("Dialysis")%> </td>
					        <%
					            set objRSext = Server.CreateObject("ADODB.Recordset") 
					            objRSext.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =2 and LabDate<= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "' order by LabDate desc " , oConn, 1, 3
					            If objRSext.EOF then
					            extDate = "1/1/1900"
					            extResult = ""
					            Else
					            extDate = objRSext("LabDate")
					            extResult= Round(objRSext("LabValue"),2)
					            End IF
					            
					            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                        " AND l.test_mcode ='NA' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate) And CDate(uwDate) > CDate(extDate) Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate) And CDate(hmcDate) > CDate(extDate) Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                        Else
		                          labsdate = extDate
		                          labsresult = extResult
		                        End If
					            
					             %>
					         <tr>
					            <td ><b>Serum Sodium</td>
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					        </tr>
					        <%MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing 
                            objRSext.Close
                            Set objRSext = Nothing %>
                            
                             <tr>
					            <td colspan="3"><b><%if len(objRS("Encephalopathy"))=0 or objRS("Encephalopathy")="Unk" then response.write "<font color=red>" %>Encephalopathy Date: <font color="red">(Pull value from most recent MELD status Change in UNET)</font></b>
					            <br />
					            <font size="-2"><input type=checkbox <%if objRS("Encephalopathy")="No" then Response.Write "CHECKED"%>>None<br>
					            <font size="-2"><input type=checkbox <%if objRS("Encephalopathy")="1-2" then Response.Write "CHECKED"%>>1-2<br>
					            <font size="-2"><input type=checkbox <%if objRS("Encephalopathy")="3-4" then Response.Write "CHECKED"%>>3-4
					            </td>
					            
					        </tr>
					        <tr>
					            <td colspan="3"><b><%if len(objRS("Ascites"))=0 or objRS("Ascites")="Unk" then response.write "<font color=red>" %>Ascites Date: <font color="red">(Pull value from most recent MELD status Change in UNET)</font></b>
					            <br />
					            <font size="-2"><input type=checkbox <%if objRS("Ascites")="No" then Response.Write "CHECKED"%>>Absent<br>
					            <font size="-2"><input type=checkbox <%if objRS("Ascites")="Light" then Response.Write "CHECKED"%>>Slight (or controlled by diuretics)<br>
					            <font size="-2"><input type=checkbox <%if objRS("Ascites")="Yes" then Response.Write "CHECKED"%>>At least moderate despite diuretic treatment
					            </td>
					            
					        </tr>
					       
					            <%
					            set objRSext = Server.CreateObject("ADODB.Recordset") 
					            objRSext.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =22 and LabDate<= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "' order by LabDate desc " , oConn, 1, 3
					            If objRSext.EOF then
					            extDate = "1/1/1900"
					            extResult = ""
					            Else
					            extDate = objRSext("LabDate")
					            extResult= Round(objRSext("LabValue"),2)
					            End IF
					            
					            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                        " AND l.test_mcode ='BIL' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate) And CDate(uwDate) > CDate(extDate) Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate) And CDate(hmcDate) > CDate(extDate) Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                        Else
		                          labsdate = extDate
		                          labsresult = extResult
		                        End If
					            
					             %>
					         <tr>
					            <td ><b>Biliribin (mg/dl)</td>
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					        </tr>
					        <%MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing 
                            objRSext.Close
                            Set objRSext = Nothing %>
                            
                            
                             <%
					             sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = l.pat_no" & _
		                        " AND l.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                        " AND l.test_mcode ='ALB' "& _
		                        " AND l.result IS NOT NULL "& _
		                        " ORDER BY l.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate)  Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate)  Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                       
		                        End If
					           
					           
					            
					             %>
					         <tr>
					            <td ><b>Albumin (g/dl)</td>
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					        </tr>
					        <%
                            MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing  %>
                            
                            
                              <%  set objRSext = Server.CreateObject("ADODB.Recordset") 
					            objRSext.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =20 and LabDate<= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "' order by LabDate desc " , oConn, 1, 3
					            If objRSext.EOF then
					            extDate = "1/1/1900"
					            extResult = ""
					            Else
					            extDate = objRSext("LabDate")
					            extResult= Round(objRSext("LabValue"),2)
					            End IF
					            
					            sql = "SELECT b.collect_dttm, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
		                        " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		            " LEFT JOIN lab_result_txt t" & _
            		            " ON r.pat_no = t.pat_no" & _
            		            " AND r.lab_result_seq = t.lab_result_seq" & _
            		            " AND t.lab_result_txt_order = 0" & _
            		            " AND t.note_no = 0" & _
            		            " AND t.lab_result_txt not like '%Cancel%'" & _
            		            " AND t.lab_result_txt not like '%Reorder%'," & _
            		      		" mcode m" & _
		                        " WHERE i1.id = '" & MRN & "'" & _
		                        " AND i1.ent_id = i2.ent_id" & _
		                        " AND i2.id = b.pat_no " & _
		                        " AND b.result_status = 'F'" &_
            		            " AND b.pat_no = r.pat_no" & _
            		            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		            " AND r.test_mcode_seq = m.mcode_seq"& _
            		            " AND b.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                        " AND m.mcode ='PROINR' "& _
		                        " AND (r.result IS NOT NULL OR t.lab_result_txt IS NOT NULL)"& _
		                        
		                        " ORDER BY b.collect_dttm  desc"
            						
					            Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					                if MindRS("result")<0 then
					                uwResult= MindRS("result_txt")
					                else
					                uwResult= Round(MindRS("result"),2)
					                End if
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					                if MindRSh("result")<0 then
					                hmcResult = MindRSh("result_txt")
					                else
					                hmcResult = Round(MindRSh("result"),2)
					                end if
					            End IF
					           
					           
					            
					            If CDate(uwDate) > CDate(hmcDate) And CDate(uwDate) > CDate(extDate) Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate) And CDate(hmcDate) > CDate(extDate) Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                        Else
		                          labsdate = extDate
		                          labsresult = extResult
		                        End If
					            
					             %>
					         <tr>
					            <td ><b>INR</td>
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					        </tr>
					        <%MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing 
                            objRSext.Close
                            Set objRSext = Nothing %>
					        
					        <tr>
					            <td ><b>Bilirubin (mg/dl) <br />(PBC/PSC/Other Cholestatitc)</td>
					            <%if objRS("PrimDx")="4220 - PRIMARY BILIARY CIRRHOSIS (PBC)" or objRS("PrimDx")="4240 - PSC: CROHN S DISEASE" or objRS("PrimDx")="4242 - PSC: NO BOWEL DISEASE" or objRS("PrimDx")="4245 - PSC: OTHER SPECIFY" or objRS("PrimDx")="4241 - PSC: ULCERATIVE COLITIS" or  objRS("SecDx")="4220 - PRIMARY BILIARY CIRRHOSIS (PBC)" or objRS("SecDx")="4240 - PSC: CROHN S DISEASE" or objRS("SecDx")="4242 - PSC: NO BOWEL DISEASE" or objRS("SecDx")="4245 - PSC: OTHER SPECIFY" or objRS("SecDx")="4241 - PSC: ULCERATIVE COLITIS" then %>
					                    <%
					                    set objRSext = Server.CreateObject("ADODB.Recordset") 
					                    objRSext.Open "Select LabDate, LabValue From LabValues Where PatientID="&objRS("PatientID")&"  and LabNum =22 and LabDate<= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'  " , oConn, 1, 3
					                    If objRSext.EOF then
					                    extDate = "1/1/1900"
					                    extResult = ""
					                    Else
					                    extDate = objRSext("LabDate")
					                    extResult= Round(objRSext("LabValue"),2)
					                    End IF
					                    
					                    sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		                                " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		                                " WHERE i1.id = '" & MRN & "'" & _
		                                " AND i1.ent_id = i2.ent_id" & _
		                                " AND i2.id = l.pat_no" & _
		                                " AND l.collect_dttm <= '"&CDate(objRS("CutDate")&" "&objRS("CutTime"))& "'" & _
		                                " AND l.test_mcode ='BIL' "& _
		                                " AND l.result IS NOT NULL "& _
		                                " ORDER BY l.collect_dttm  desc"
                    						
					                    Set MindRS = conn_mind.Execute(sql)
					            If MindRS.EOF then
					            uwDate = "1/1/1900"
					            Else
					            uwDate = MindRS("collect_dttm")
					            uwResult= Round(MindRS("result"),2)
					            End IF
					            Set MindRSh = conn_mindh.Execute(sql)
					            If MindRSh.EOF then
					            hmcDate = "1/1/1900"
					            Else
					            hmcDate = MindRSh("collect_dttm")
					            hmcResult = Round(MindRSh("result"),2)
					            End IF
					            
					            If CDate(uwDate) > CDate(hmcDate) And CDate(uwDate) > CDate(extDate) Then
		                          labsdate = uwDate
		                          labsresult = uwResult
		                        ElseIf CDate(hmcDate) > CDate(uwDate) And CDate(hmcDate) > CDate(extDate) Then
		                         labsdate = hmcDate
		                         labsresult = hmcResult
		                        Else
		                          labsdate = extDate
		                          labsresult = extResult
		                        End If
					            
					             %>
					        
					            <td ><%=labsresult%></td>
					            <td><%=FormatDateTime(labsdate,2)&" "&FormatDateTime(labsdate,4)%></td>
					    
					        <%MindRS.Close
                            Set MindRS = Nothing 
                            MindRSh.Close
                            Set MindRSh = Nothing 
                            objRSext.Close
                            Set objRSext = Nothing %>
					            <%else %>
					                    <td ></td>
					                    <td></td>
					            <%end if %>
					        </tr>
					        </table>
					      </td>
					   </tr>
                            
                            </table>
					
										
					</form>
	<%end if %>				
                    
				<%	'Close and dereference database objects
                    
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					
		
					conn_mind.Close
					Set conn_mind = Nothing
					
					conn_mindh.Close
					Set conn_mindh = Nothing
					
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>


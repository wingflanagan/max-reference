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
					Dim objRS3
					Dim objRS6
					Dim mindRSBil1
					Dim objCmd
					Dim LastSeenMD
					Dim objParm2
					Dim ObjRS2
					Dim ObjRS2bis
					Dim ObjRS3bis
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim ObjRS4
					Dim ObjRS5
					Dim ObjRS5bis
					Dim ObjRS4bis
					Dim Labresult
					Dim MindRSApp
					Dim mindRSBil
					Dim conn_mind
					Dim conn_mindh
					Dim valCre
					Dim valBili
					Dim valNa
					Dim valINR
					Dim valMELDDate
					Dim valMELD
					Dim objRSBil
					Dim UMRN
					Dim mindRS
					Dim mindRS1
					Dim maxlabdate
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")
				
					
					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")
					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC Liver Transplant Program</font></center>
						<center><font size=+1>Selection Committee Review Active Liver Waiting List as of <%=Date%> </font></center>
						<br>
						<br>


<table border=1 cellpadding="0" cellspacing="0" width="100%">
<tr><th bgcolor="#dbdbdb"><font size="-2">ABO</th>
    <th bgcolor="#dbdbdb"><font size="-2">MELD List/Lab</th>
    <th bgcolor="#dbdbdb"><font size="-2">Days on MELD Except./Lab MELD</th>
    <th bgcolor="#dbdbdb"><font size="-2">Sicker than MELD</th>
    <th bgcolor="#dbdbdb"><font size="-2">In House</th>
    <th bgcolor="#dbdbdb"><font size="-2">Patient Name</th>
    <th bgcolor="#dbdbdb"><font size="-2">____U#____</th>
    <th bgcolor="#dbdbdb"><font size="-2">Other Organ</th>
    <th bgcolor="#dbdbdb"><font size="-2">Age</th>
    <th bgcolor="#dbdbdb"><font size="-2">Height (cm)</th>
    <th bgcolor="#dbdbdb"><font size="-2">Weight (kg)</th>
    <th bgcolor="#dbdbdb"><font size="-2">BMI</th>
    <th bgcolor="#dbdbdb"><font size="-2">Diagnosis</th>
    <th bgcolor="#dbdbdb"><font size="-2">Previous Abd. Surg.</th>
    <th bgcolor="#dbdbdb"><font size="-2">Spec. Considerations</th>
    <th bgcolor="#dbdbdb"><font size="-2">Last/Future ECHO</th>
    <th bgcolor="#dbdbdb"><font size="-2">Last/Future Abd. Image</th>
    <th bgcolor="#dbdbdb"><font size="-2">Last Donor Accept. Criteria</th>
    <th bgcolor="#dbdbdb"><font size="-2">Accept HCV NAT+</th>
    <th bgcolor="#dbdbdb"><font size="-2">Accept SVC-2+</th>
    <th bgcolor="#dbdbdb"><font size="-2">Travel Time</th>
    <th bgcolor="#dbdbdb"><font size="-2">Hep. Adv.</th>
    <th bgcolor="#dbdbdb"><font size="-2">Last Seen By</th>
   
    
</tr>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select Top(10) * from max_adm.List10LWait where ABO='O' order by MELDScore desc, DaysFromException desc, DaysFromMELD desc"
objRS1.Open strOpen , Oconn, 1, 3
%>
<%Do while not objRS1.EOF
   
        LastSeenMD =""
    
    	'get lab Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                    
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                	maxlabdate=""
                   
					objRS.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20 order by LabDate desc " , oConn, 1, 3
					maxlabdate="1/1/1900"
					Do While not objRS.EOF
					set objRSBil = Server.CreateObject("ADODB.Recordset") 
					objRSBil.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =22 and LabDate='"&objRS("LabDate")&"' " , oConn, 1, 3 
					if not objRSBil.EOF then
					    maxlabdate=objRS("LabDate")
					    objRSBil.Close
		                Set objRSBil = Nothing
		                Exit Do
					else
					    objRS.MoveNext  
					    objRSBil.Close
		                Set objRSBil = Nothing
					    
					End If    
					Loop
					
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext  
					    mindRSBil.Close
		                Set mindRSBil = Nothing
					    
					End If    
		Loop
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext  
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
					    
					End If    
		Loop
	
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(maxlabdate)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

		If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult) then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        
					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					
        					End If
                        
                        End If
                        
                        

    Set objRS2 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled<='"&date()&"' order by DateScheduled desc "
    objRS2.Open strOpen , Oconn, 1, 3
    
    Set objRS2bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled>'"&date()&"' order by DateScheduled desc "
    objRS2bis.Open strOpen , Oconn, 1, 3
    
    Set objRS3 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled<='"&date()&"'  order by DateScheduled desc "
    objRS3.Open strOpen , Oconn, 1, 3
    
     Set objRS3bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled>'"&date()&"'  order by DateScheduled desc "
    objRS3bis.Open strOpen , Oconn, 1, 3
    
    Set objRS4 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&UMRN&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
   
    Set objRS5 =  Server.CreateObject("ADODB.Recordset")
	objRS5.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and ReviewedYN ='Yes' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS5bis =  Server.CreateObject("ADODB.Recordset")
	objRS5bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptHCNAT ='Yes' or AcceptHCNAT ='No') and ReviewDate>='3/1/2018' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
	objRS4bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptSCV2 ='Yes' or AcceptSCV2 ='No') order by ReviewDate desc", Oconn, 1, 3
	
					
   ' get last provider seen in clinic
	Set MindRSApp = conn_mind.Execute("SELECT b.prov_cd, a.sv_dt, a.sv_status" & _
    " FROM sv a, sv_prov b" & _
    " WHERE a.pat_no = '" & UMRN & "'" & _
    "AND  b.pat_no = '" & UMRN & "'" & _
    " AND a.clinic_cd in ('538','545','544','537')" & _
    " AND b.prov_cd in ('4105632','4105469','4001706','20185594','20136790','20084636','20033897','18738','20156413','20232734','20239218')" & _
    " AND a.sv_status in ('AR','COM')" &_
    "AND b.relation_cd ='PERF' "&_
    " AND b.sv_seq = a.sv_seq "&_
    " Order by a.sv_dt desc " )

    if not MindRSApp.EOF then
    
   
             
        set objRS6 = Server.CreateObject("ADODB.Recordset")
        objRS6.Open "Select MDInitials From Attendings Where MINDID='"&MindRSApp("prov_cd")&"'    " , oConn, 1, 3
        if not objRS6.EOF then LastSeenMD = objRS6("MDInitials")
        
        objRS6.Close
		Set objRS6 = Nothing
		
    End If
    MindRSApp.Close
	Set MindRSApp = Nothing    
   
    %>
<tr><td align="center"><font size="-2"><%=objRS1("ABO")%></td>
    <td align="center"><font size="-2"><%=objRS1("MELDScore")%> / <%=valMELD%></td>
    <td align="center"><font size="-2"><%=objRS1("DaysFromException")%> / <%=objRS1("DaysFromMELD")%></td>
    <td align="center"><font size="-2"><%=objRS1("SickerThanMELD")%></td>
    <td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("Unit")%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientName")%></td>
    <td align="center"><font size="-2"><%=UMRN%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientStatus")%></td>
    <td align="center"><font size="-2"><%=objRS1("Age")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("cmHeight"))>0 then Response.Write Round(objRS1("cmHeight"),0)%></td>
    <td align="center"><font size="-2"><%=objRS1("kgWeight")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("BMI"))>0 then Response.Write Round(objRS1("BMI"),1)%></td>
    <td align="center"><font size="-2"><%=objRS1("PrimBriefDx")&" "&objRS1("SecBriefDx")%></td>
    <td align="center"><font size="-2"><%=objRS1("PrevAbdSurgDetail")%></td>
    <td align="center"><font size="-2"><%=objRS1("SpecConsider")&" "&objRS1("OtherFactors")%></td>
    <td align="center"><font size="-2"><%if not objRS2.EOF then response.write objRS2("DateScheduled")%>/<br><%if not objRS2bis.EOF then response.write objRS2bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS3.EOF then response.write objRS3("DateScheduled")%>/<br><%if not objRS3bis.EOF then response.write objRS3bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS5.EOF then response.write objRS5("ReviewDate")%></td>
    <td align="center"><font size="-2"><%if not objRS5bis.EOF then response.write objRS5bis("AcceptHCNAT")%></td>
    <td align="center"><font size="-2"><%if not objRS4bis.EOF then response.write objRS4bis("AcceptSCV2")%></td>
    <td align="center"><font size="-2"><%=objRS1("TravelTime")%></td>
    <td align="center"><font size="-2"><%=objRS1("MDInitials")%></td>
    <td align="center"><font size="-2"><%=LastSeenMD%></td>
</tr>
<%
objRS5.Close
Set objRS5 = Nothing

objRS5bis.Close
Set objRS5bis = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS4bis.Close
Set objRS4bis = Nothing

objRS3.Close
Set objRS3 = Nothing

objRS2.Close
Set objRS2 = Nothing

objRS3bis.Close
Set objRS3bis = Nothing

objRS2bis.Close
Set objRS2bis = Nothing

objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>
<tr ><td  colspan="23"><hr /></td></tr>

<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select Top(10) * from max_adm.List10LWait where ABO='A' order by MELDScore desc, DaysFromException desc, DaysFromMELD desc"
objRS1.Open strOpen , Oconn, 1, 3%>
<%Do while not objRS1.EOF
       LastSeenMD =""
    
    'get lab Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                    
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                   maxlabdate=""
                   
					objRS.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20 order by LabDate desc " , oConn, 1, 3
					maxlabdate="1/1/1900"
					Do While not objRS.EOF
					set objRSBil = Server.CreateObject("ADODB.Recordset") 
					objRSBil.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =22 and LabDate='"&objRS("LabDate")&"' " , oConn, 1, 3 
					if not objRSBil.EOF then
					    maxlabdate=objRS("LabDate")
					    objRSBil.Close
		                Set objRSBil = Nothing
		                Exit Do
					else
					    objRS.MoveNext  
					    objRSBil.Close
		                Set objRSBil = Nothing
					    
					End If    
					Loop
					
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext  
					    mindRSBil.Close
		                Set mindRSBil = Nothing
					    
					End If    
		Loop
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext  
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
					    
					End If    
		Loop
	
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(maxlabdate)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult) then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult) then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult) then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        
					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					
        					End If
                        
                        End If

    Set objRS2 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled<='"&date()&"' order by DateScheduled desc "
    objRS2.Open strOpen , Oconn, 1, 3

    Set objRS2bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled>'"&date()&"' order by DateScheduled desc "
    objRS2bis.Open strOpen , Oconn, 1, 3
    
    Set objRS3 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled<='"&date()&"'  order by DateScheduled desc "
    objRS3.Open strOpen , Oconn, 1, 3
    
     Set objRS3bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled>'"&date()&"'  order by DateScheduled desc "
    objRS3bis.Open strOpen , Oconn, 1, 3
    
    Set objRS4 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&UMRN&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
    
    Set objRS5 =  Server.CreateObject("ADODB.Recordset")
	objRS5.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and ReviewedYN ='Yes' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS5bis =  Server.CreateObject("ADODB.Recordset")
	objRS5bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptHCNAT ='Yes' or AcceptHCNAT ='No') and ReviewDate>='3/1/2018' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
	objRS4bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptSCV2 ='Yes' or AcceptSCV2 ='No')  order by ReviewDate desc", Oconn, 1, 3
	
	
	 ' get last provider seen in clinic
	Set MindRSApp = conn_mind.Execute("SELECT b.prov_cd, a.sv_dt, a.sv_status" & _
    " FROM sv a, sv_prov b" & _
    " WHERE a.pat_no = '" & UMRN & "'" & _
    "AND  b.pat_no = '" & UMRN & "'" & _
    " AND a.clinic_cd in ('538','545','544','537')" & _
    " AND b.prov_cd in ('4105632','4105469','4001706','20185594','20136790','20084636','20033897','18738','20156413','20232734','20239218')" & _
    " AND a.sv_status in ('AR','COM')" &_
    "AND b.relation_cd ='PERF' "&_
    " AND b.sv_seq = a.sv_seq "&_
    " Order by a.sv_dt desc " )

    if not MindRSApp.EOF then
     
             
        set objRS6 = Server.CreateObject("ADODB.Recordset")
        objRS6.Open "Select MDInitials From Attendings Where MINDID='"&MindRSApp("prov_cd")&"'    " , oConn, 1, 3
        if not objRS6.EOF then LastSeenMD = objRS6("MDInitials")
        
        objRS6.Close
		Set objRS6 = Nothing
		
    End If
    MindRSApp.Close
	Set MindRSApp = Nothing  
	
	%>
<tr><td align="center"><font size="-2"><%=objRS1("ABO")%></td>
    <td align="center"><font size="-2"><%=objRS1("MELDScore")%> / <%=valMELD%></td>
    <td align="center"><font size="-2"><%=objRS1("DaysFromException")%> / <%=objRS1("DaysFromMELD")%></td>
    <td align="center"><font size="-2"><%=objRS1("SickerThanMELD")%></td>
    <td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("Unit")%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientName")%></td>
    <td align="center"><font size="-2"><%=UMRN%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientStatus")%></td>
    <td align="center"><font size="-2"><%=objRS1("Age")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("cmHeight"))>0 then Response.Write Round(objRS1("cmHeight"),0)%></td>
    <td align="center"><font size="-2"><%=objRS1("kgWeight")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("BMI"))>0 then Response.Write Round(objRS1("BMI"),1)%></td>
    <td align="center"><font size="-2"><%=objRS1("PrimBriefDx")&" "&objRS1("SecBriefDx")%></td>
    <td align="center"><font size="-2"><%=objRS1("PrevAbdSurgDetail")%></td>
    <td align="center"><font size="-2"><%=objRS1("SpecConsider")&" "&objRS1("OtherFactors")%></td>
    <td align="center"><font size="-2"><%if not objRS2.EOF then response.write objRS2("DateScheduled")%>/<br><%if not objRS2bis.EOF then response.write objRS2bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS3.EOF then response.write objRS3("DateScheduled")%>/<br><%if not objRS3bis.EOF then response.write objRS3bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS5.EOF then response.write objRS5("ReviewDate")%></td>
    <td align="center"><font size="-2"><%if not objRS5bis.EOF then response.write objRS5bis("AcceptHCNAT")%></td>
    <td align="center"><font size="-2"><%if not objRS4bis.EOF then response.write objRS4bis("AcceptSCV2")%></td>
    <td align="center"><font size="-2"><%=objRS1("TravelTime")%></td>
    <td align="center"><font size="-2"><%=objRS1("MDInitials")%></td>
    <td align="center"><font size="-2"><%=LastSeenMD%></td>
</tr>
<%
objRS5.Close
Set objRS5 = Nothing

objRS5bis.Close
Set objRS5bis = Nothing

objRS4bis.Close
Set objRS4bis = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS3.Close
Set objRS3 = Nothing

objRS2.Close
Set objRS2 = Nothing

objRS3bis.Close
Set objRS3bis = Nothing

objRS2bis.Close
Set objRS2bis = Nothing

objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>

<tr><td colspan="23"><hr /></td></tr>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select Top(10) * from max_adm.List10LWait where ABO='B' order by MELDScore desc, DaysFromException desc, DaysFromMELD desc"
objRS1.Open strOpen , Oconn, 1, 3%>
<%Do while not objRS1.EOF
    LastSeenMD =""
    'get lab Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                    
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                   maxlabdate=""
                   
					objRS.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20 order by LabDate desc " , oConn, 1, 3
					maxlabdate="1/1/1900"
					Do While not objRS.EOF
					set objRSBil = Server.CreateObject("ADODB.Recordset") 
					objRSBil.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =22 and LabDate='"&objRS("LabDate")&"' " , oConn, 1, 3 
					if not objRSBil.EOF then
					    maxlabdate=objRS("LabDate")
					    objRSBil.Close
		                Set objRSBil = Nothing
		                Exit Do
					else
					    objRS.MoveNext  
					    objRSBil.Close
		                Set objRSBil = Nothing
					    
					End If    
					Loop
					
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext  
					    mindRSBil.Close
		                Set mindRSBil = Nothing
					    
					End If    
		Loop
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext  
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
					    
					End If    
		Loop
	
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(maxlabdate)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult)  then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult) then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult) then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        
					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					
        					End If
                        
                        End If

    Set objRS2 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled<='"&date()&"' order by DateScheduled desc "
    objRS2.Open strOpen , Oconn, 1, 3
    
   Set objRS2bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled>'"&date()&"' order by DateScheduled desc "
    objRS2bis.Open strOpen , Oconn, 1, 3
    
    Set objRS3 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled<='"&date()&"'  order by DateScheduled desc "
    objRS3.Open strOpen , Oconn, 1, 3
    
     Set objRS3bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled>'"&date()&"'  order by DateScheduled desc "
    objRS3bis.Open strOpen , Oconn, 1, 3
    
    Set objRS4 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&UMRN&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
    
    Set objRS5 =  Server.CreateObject("ADODB.Recordset")
	objRS5.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and ReviewedYN ='Yes' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS5bis =  Server.CreateObject("ADODB.Recordset")
	objRS5bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptHCNAT ='Yes' or AcceptHCNAT ='No') and ReviewDate>='3/1/2018' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
	objRS4bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptSCV2 ='Yes' or AcceptSCV2 ='No') order by ReviewDate desc", Oconn, 1, 3
	
	
	 ' get last provider seen in clinic
	Set MindRSApp = conn_mind.Execute("SELECT b.prov_cd, a.sv_dt, a.sv_status" & _
    " FROM sv a, sv_prov b" & _
    " WHERE a.pat_no = '" & UMRN & "'" & _
    "AND  b.pat_no = '" & UMRN & "'" & _
    " AND a.clinic_cd in ('538','545','544','537')" & _
    " AND b.prov_cd in ('4105632','4105469','4001706','20185594','20136790','20084636','20033897','18738','20156413','20232734','20239218')" & _
    " AND a.sv_status in ('AR','COM')" &_
    "AND b.relation_cd ='PERF' "&_
    " AND b.sv_seq = a.sv_seq "&_
    " Order by a.sv_dt desc " )

    if not MindRSApp.EOF then
             
        set objRS6 = Server.CreateObject("ADODB.Recordset")
        objRS6.Open "Select MDInitials From Attendings Where MINDID='"&MindRSApp("prov_cd")&"'    " , oConn, 1, 3
        if not objRS6.EOF then LastSeenMD = objRS6("MDInitials")
        
        objRS6.Close
		Set objRS6 = Nothing
		
    End If
    MindRSApp.Close
	Set MindRSApp = Nothing  
	%>
<tr><td align="center"><font size="-2"><%=objRS1("ABO")%></td>
    <td align="center"><font size="-2"><%=objRS1("MELDScore")%> / <%=valMELD%></td>
    <td align="center"><font size="-2"><%=objRS1("DaysFromException")%> / <%=objRS1("DaysFromMELD")%></td>
    <td align="center"><font size="-2"><%=objRS1("SickerThanMELD")%></td>
    <td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("Unit")%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientName")%></td>
    <td align="center"><font size="-2"><%=UMRN%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientStatus")%></td>
    <td align="center"><font size="-2"><%=objRS1("Age")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("cmHeight"))>0 then Response.Write Round(objRS1("cmHeight"),0)%></td>
    <td align="center"><font size="-2"><%=objRS1("kgWeight")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("BMI"))>0 then Response.Write Round(objRS1("BMI"),1)%></td>
    <td align="center"><font size="-2"><%=objRS1("PrimBriefDx")&" "&objRS1("SecBriefDx")%></td>
    <td align="center"><font size="-2"><%=objRS1("PrevAbdSurgDetail")%></td>
    <td align="center"><font size="-2"><%=objRS1("SpecConsider")&" "&objRS1("OtherFactors")%></td>
    <td align="center"><font size="-2"><%if not objRS2.EOF then response.write objRS2("DateScheduled")%>/<br><%if not objRS2bis.EOF then response.write objRS2bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS3.EOF then response.write objRS3("DateScheduled")%>/<br><%if not objRS3bis.EOF then response.write objRS3bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS5.EOF then response.write objRS5("ReviewDate")%></td>
    <td align="center"><font size="-2"><%if not objRS5bis.EOF then response.write objRS5bis("AcceptHCNAT")%></td>
    <td align="center"><font size="-2"><%if not objRS4bis.EOF then response.write objRS4bis("AcceptSCV2")%></td>
    <td align="center"><font size="-2"><%=objRS1("TravelTime")%></td>
    <td align="center"><font size="-2"><%=objRS1("MDInitials")%></td>
    <td align="center"><font size="-2"><%=LastSeenMD%></td>
</tr>
<%
objRS5.Close
Set objRS5 = Nothing

objRS5bis.Close
Set objRS5bis = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS4bis.Close
Set objRS4bis = Nothing

objRS3.Close
Set objRS3 = Nothing

objRS2.Close
Set objRS2 = Nothing

objRS3bis.Close
Set objRS3bis = Nothing

objRS2bis.Close
Set objRS2bis = Nothing

objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>

<tr><td colspan="23"><hr /></td></tr>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
strOpen = "Select Top(10) * from max_adm.List10LWait where ABO ='AB' order by MELDScore desc, DaysFromException desc, DaysFromMELD desc"
objRS1.Open strOpen , Oconn, 1, 3%>
<%if objRS1.EOF then %>
<tr><td align="center"><font size="-2">AB</td>
    <td></td>
</tr>
<%end if %>
<%Do while not objRS1.EOF
    LastSeenMD =""
    
    'get lab Meld score
						valCre=""
                        valBili=""
                        valNa=""
                        valINR=""
                        valMELD=""
                    
                        valMELDDate=""
                        
                        
                    UMRN = "U" & Replace(objRS1("HospitalNum"),"-","")    
                     set objRS = Server.CreateObject("ADODB.Recordset")   
                    maxlabsdate=""
                	maxOrigin = ""
                   maxlabdate=""
                   
					objRS.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =20 order by LabDate desc " , oConn, 1, 3
					maxlabdate="1/1/1900"
					Do While not objRS.EOF
					set objRSBil = Server.CreateObject("ADODB.Recordset") 
					objRSBil.Open "Select labdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =22 and LabDate='"&objRS("LabDate")&"' " , oConn, 1, 3 
					if not objRSBil.EOF then
					    maxlabdate=objRS("LabDate")
					    objRSBil.Close
		                Set objRSBil = Nothing
		                Exit Do
					else
					    objRS.MoveNext  
					    objRSBil.Close
		                Set objRSBil = Nothing
					    
					End If    
					Loop
					
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = "1/1/1900"
		Do While not mindRS.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil = conn_mind.Execute(sql)
		        if not mindRSBil.EOF then
					    maxcollectdate=mindRS("collect_dttm")
					    mindRSBil.Close
		                Set mindRSBil = Nothing
		                Exit Do
					else
					    mindRS.MoveNext  
					    mindRSBil.Close
		                Set mindRSBil = Nothing
					    
					End If    
		Loop
		
		
		sql = "SELECT l.collect_dttm " & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.result IS NOT NULL " & _
		" AND l.test_mcode ='PROINR' " & _
		" ORDER BY l.collect_dttm  desc"
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = "1/1/1900"
		Do While not mindRS1.EOF
				
		        sql = "SELECT l.collect_dttm" & _
		        " FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		        " WHERE i1.id = '" & UMRN & "'" & _
		        " AND i1.ent_id = i2.ent_id" & _
		        " AND i2.id = l.pat_no" & _
		        " AND l.collect_dttm = '" &mindRS1("collect_dttm")& "'" & _
		        " AND l.test_mcode ='BIL' "
		        Set mindRSBil1 = conn_mindh.Execute(sql)
		        if not mindRSBil1.EOF then
					    maxcollectdate1=mindRS1("collect_dttm")
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
		                Exit Do
					else
					    mindRS1.MoveNext  
					    mindRSBil1.Close
		                Set mindRSBil1 = Nothing
					    
					End If    
		Loop
	
					
If CDate(maxcollectdate)="1/1/1900" and  CDate(maxcollectdate1)="1/1/1900" and CDate(maxlabdate)="1/1/1900" Then
    maxlabsdate = "1/1/1900"
Else

					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(maxlabdate) Then
		  maxlabsdate = maxcollectdate
		  maxOrigin = "UW"
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(maxlabdate) Then
		 maxlabsdate = maxcollectdate1
		 maxOrigin = "H"
		Else
		  maxlabsdate = maxlabdate
		  maxOrigin = "Ext"
		End If

End If
					objRS.Close
					Set objRS = Nothing
					mindRS.Close
					Set mindRS = Nothing
					mindRS1.Close
					Set mindRS1 = Nothing
					
			labresult = ""		

If maxlabsdate="" or maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS = conn_mind.Execute(sql)
		labresult = mindRS("result")
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='PROINR' "
		Set mindRS1 = conn_mindh.Execute(sql)
		labresult = mindRS1("result")
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =20 " , oConn, 1, 3
			labresult = objRS3("LabValue")
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If          

                    If Len(labresult)>0 and IsNumeric(labresult) then
                         If labresult<1 then 
                            valINR = 1
                         Else 
                            valINR= labresult 
                         End If
                        End If   
                        
                        
			labresult = ""	
			
If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='NA' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =2 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                        
                        
                  If Len(labresult)>0 and IsNumeric(labresult) then
                     If labresult<125 then 
                        valNa = 125
                     Elseif labresult>137 then 
                        valNa = 137
                     Else 
                        valNa= labresult 
                     End If
                    End If  
    
                    
                    
  labresult = ""					

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='BIL' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =22 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If

                If Len(labresult)>0 and IsNumeric(labresult) then
                     If labresult<1 then 
                        valBili = 1
                     Else 
                        valBili= labresult 
                     End If
                    End If
                        
                        
                    
    
                    
                    
  labresult = ""		
  

                        

If maxlabsdate="1/1/1900"  Then

        maxlabsdate = ""

Else

        If maxOrigin = "UW" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS = conn_mind.Execute(sql)
		If not mindRS.EOF then
		labresult = mindRS("result")
		End If
		mindRS.Close
		Set mindRS = Nothing
        
        Elseif maxOrigin = "H" then
            sql = "SELECT l.collect_dttm, result=isnull(l.result,-1)" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & UMRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm = '" &maxlabsdate& "'" & _
		" AND l.test_mcode ='CRE' "
		Set mindRS1 = conn_mindh.Execute(sql)
		If not mindRS1.EOF then
		labresult = mindRS1("result")
		End If
		mindRS1.Close
		Set mindRS1 = Nothing
        
        elseif maxOrigin = "Ext" then
            set objRS3 = Server.CreateObject("ADODB.Recordset")
		    objRS3.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '"&maxlabsdate&"' and LabNum =7 " , oConn, 1, 3
			If not objRS3.EOF then
			labresult = objRS3("LabValue")
			End If
			objRS3.Close
			Set objRS3 = Nothing	    
        
        End If

End If                   
                    
                    
                    If Len(labresult)>0 and IsNumeric(labresult) then
                    If objRS1("DialysisType")= "Hemodialysis" or objRS1("DialysisType")= "Peritoneal Dialysis" then
                        valCre=4
                     ElseIf  labresult<1 then 
                        valCre = 1
                     Elseif labresult>4 then 
                        valCre = 4
                     Else
                        valCre= labresult 
                     End If
                    End If

                    

                        

                        If len(valCRE)>0 and Len(valBili)>0 and Len(valINR)>0 then
                        valMELD = Round((0.957*Log(valCre)+0.378*Log(valBili)+1.120*Log(valINR)+0.643)*10,0)
                        valMELDDate =  FormatDateTime(maxlabsdate,2)
                        
                         If valMELD>40 then 
					             valMELD = 40
					        End If
					        
					        If valMELD>11 and Len(valNa)>0 then
					        valMELD = CLng(valMELD + 1.32 * (137 - valNa) - (0.033 * valMELD *(137 - valNa)))
        					
        					End If
                        
                        End If
  

    Set objRS2 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled<='"&date()&"' order by DateScheduled desc "
    objRS2.Open strOpen , Oconn, 1, 3

    Set objRS2bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null and (TestName LIKE 'ECHO%'  ) and DateScheduled>'"&date()&"' order by DateScheduled desc "
    objRS2bis.Open strOpen , Oconn, 1, 3
    
    Set objRS3 = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled<='"&date()&"'  order by DateScheduled desc "
    objRS3.Open strOpen , Oconn, 1, 3
    
     Set objRS3bis = Server.CreateObject("ADODB.Recordset")
    strOpen = "Select * from TestScheduling where PatientID = '"&objRS1("PatientID")&"' and DateCancelled is Null  and (TestName LIKE 'Abdom%'  ) and DateScheduled>'"&date()&"'  order by DateScheduled desc "
    objRS3bis.Open strOpen , Oconn, 1, 3
    
    Set objRS4 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&UMRN&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
   
    Set objRS5 =  Server.CreateObject("ADODB.Recordset")
	objRS5.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and ReviewedYN ='Yes' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS5bis =  Server.CreateObject("ADODB.Recordset")
	objRS5bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptHCNAT ='Yes' or AcceptHCNAT ='No') and ReviewDate>='3/1/2018' order by ReviewDate desc", Oconn, 1, 3
	
	Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
	objRS4bis.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&objRS1("ReferralID")&"' and (AcceptSCV2 ='Yes' or AcceptSCV2 ='No') order by ReviewDate desc", Oconn, 1, 3
	
	
	 ' get last provider seen in clinic
	Set MindRSApp = conn_mind.Execute("SELECT b.prov_cd, a.sv_dt, a.sv_status" & _
    " FROM sv a, sv_prov b" & _
    " WHERE a.pat_no = '" & UMRN & "'" & _
    "AND  b.pat_no = '" & UMRN & "'" & _
    " AND a.clinic_cd in ('538','545','544','537')" & _
    " AND b.prov_cd in ('4105632','4105469','4001706','20185594','20136790','20084636','20033897','18738','20156413','20232734','20239218')" & _
    " AND a.sv_status in ('AR','COM')" &_
    "AND b.relation_cd ='PERF' "&_
    " AND b.sv_seq = a.sv_seq "&_
    " Order by a.sv_dt desc " )

    if not MindRSApp.EOF then
             
        set objRS6 = Server.CreateObject("ADODB.Recordset")
        objRS6.Open "Select MDInitials From Attendings Where MINDID='"&MindRSApp("prov_cd")&"'    " , oConn, 1, 3
        if not objRS6.EOF then LastSeenMD = objRS6("MDInitials")
        
        objRS6.Close
		Set objRS6 = Nothing
		
    End If
    MindRSApp.Close
	Set MindRSApp = Nothing  
	%>
    
<tr><td align="center"><font size="-2"><%=objRS1("ABO")%></td>
    <td align="center"><font size="-2"><%=objRS1("MELDScore")%> / <%=valMELD%></td>
    <td align="center"><font size="-2"><%=objRS1("DaysFromException")%> / <%=objRS1("DaysFromMELD")%></td>
    <td align="center"><font size="-2"><%=objRS1("SickerThanMELD")%></td>
    <td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("Unit")%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientName")%></td>
    <td align="center"><font size="-2"><%=UMRN%></td>
    <td align="center"><font size="-2"><%=objRS1("PatientStatus")%></td>
    <td align="center"><font size="-2"><%=objRS1("Age")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("cmHeight"))>0 then Response.Write Round(objRS1("cmHeight"),0)%></td>
    <td align="center"><font size="-2"><%=objRS1("kgWeight")%></td>
    <td align="center"><font size="-2"><%If Len(objRS1("BMI"))>0 then Response.Write Round(objRS1("BMI"),1)%></td>
    <td align="center"><font size="-2"><%=objRS1("PrimBriefDx")&" "&objRS1("SecBriefDx")%></td>
    <td align="center"><font size="-2"><%=objRS1("PrevAbdSurgDetail")%></td>
    <td align="center"><font size="-2"><%=objRS1("SpecConsider")&" "&objRS1("OtherFactors")%></td>
    <td align="center"><font size="-2"><%if not objRS2.EOF then response.write objRS2("DateScheduled")%>/<br><%if not objRS2bis.EOF then response.write objRS2bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS3.EOF then response.write objRS3("DateScheduled")%>/<br><%if not objRS3bis.EOF then response.write objRS3bis("DateScheduled")%></td>
    <td align="center"><font size="-2"><%if not objRS5.EOF then response.write objRS5("ReviewDate")%></td>
    <td align="center"><font size="-2"><%if not objRS5bis.EOF then response.write objRS5bis("AcceptHCNAT")%></td>
    <td align="center"><font size="-2"><%if not objRS4bis.EOF then response.write objRS4bis("AcceptSCV2")%></td>
    <td align="center"><font size="-2"><%=objRS1("TravelTime")%></td>
    <td align="center"><font size="-2"><%=objRS1("MDInitials")%></td>
    <td align="center"><font size="-2"><%=LastSeenMD%></td>
</tr>
<%
objRS5.Close
Set objRS5 = Nothing

objRS5bis.Close
Set objRS5bis = Nothing

objRS4bis.Close
Set objRS4bis = Nothing

objRS4.Close
Set objRS4 = Nothing

objRS3.Close
Set objRS3 = Nothing

objRS2.Close
Set objRS2 = Nothing

objRS3bis.Close
Set objRS3bis = Nothing

objRS2bis.Close
Set objRS2bis = Nothing

objRS1.MoveNext
Loop
objRS1.Close
Set objRS1 = Nothing%>

</table>
<%			
conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
oConn.Close
			Set oConn = Nothing%>
					</p>
	</body>

</html>

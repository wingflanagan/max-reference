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
					Dim ObjRS
					Dim Counter
					Dim conn_mind
					Dim  conn_mindh
					Dim rs
					Dim extLabDate
					Dim sql
					Dim MindRS
					Dim MindRSIGG
					Dim MindRSIGM
					Dim MindRSNA
					Dim MindRS1
					Dim Numresult
					Dim Numresult1
					Dim MRN

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					%>
	<br><center><font size=+2>UWMC SOT Infectious Disease Program</font></center>
						<center><font size=+1><%=Request.Form("txtOrgan")%> Transplant Recipient and Donor CMV <%=Request.Form("txtCMV")%> Report as of <%=Date%> </font></center>
						<br>
						<br>
<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
if Request.Form("txtCMV")="UNK" then

        if Request.Form("txtOrgan")="Liver" then
        strOpen = "Select * from max_adm.ListIDReviewLTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and  (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Kidney" then
        strOpen = "Select * from max_adm.ListIDReviewKTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="KP" then
        strOpen = "Select * from max_adm.ListIDReviewKPTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Pancreas" then
        strOpen = "Select * from max_adm.ListIDReviewPTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Heart" then
        strOpen = "Select * from max_adm.ListIDReviewHeartTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Lung" then
        strOpen = "Select * from max_adm.ListIDReviewLungTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and (DonorCMV='"&Request.Form("txtCMV")&"' OR DonorCMV Is NULL OR DonorCMV = '') order by TxDate, PatientName "
        End if
        
 else
 
        if Request.Form("txtOrgan")="Liver" then
        strOpen = "Select * from max_adm.ListIDReviewLTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and  DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Kidney" then
        strOpen = "Select * from max_adm.ListIDReviewKTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="KP" then
        strOpen = "Select * from max_adm.ListIDReviewKPTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Pancreas" then
        strOpen = "Select * from max_adm.ListIDReviewPTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Heart" then
        strOpen = "Select * from max_adm.ListIDReviewHeartTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        elseif Request.Form("txtOrgan")="Lung" then
        strOpen = "Select * from max_adm.ListIDReviewLungTxSerology where (TxDate between '"&Request.Form("txtYearStart")&"' and '"&Request.Form("txtYearEnd")+1&"') and DonorCMV='"&Request.Form("txtCMV")&"' order by TxDate, PatientName "
        End if
 
 
 End If       

objRS1.Open strOpen , Oconn, 1, 3

	%>
<table border=1 cellpadding="0" cellspacing="0" width="100%">
<th><font size=-2>TxDate</th>
<th><font size=-2>Organ</th>
<th><font size=-2>Patient Name</th>
<th><font size=-2>U#</th>
<th><font size=-2>Patient Status</th>
<th><font size=-2>Death Date</th>
<th><font size=-2>Donor CMV</th>
<th><font size=-2>Rec CMV Date1</th>
<th><font size=-2>Rec CMVIGG1</th>
<th><font size=-2>Rec CMVIGM1</th>
<th><font size=-2>Rec CMVAb1</th>
<th><font size=-2>Rec CMV Date2</th>
<th><font size=-2>Rec CMVIGG2</th>
<th><font size=-2>Rec CMVIGM2</th>
<th><font size=-2>Rec CMVAb2</th>
<th><font size=-2>Rec CMV Date3</th>
<th><font size=-2>Rec CMVIGG3</th>
<th><font size=-2>Rec CMVIGM3</th>
<th><font size=-2>Rec CMVAb3</th>
<tr>
<%
Do while not objRS1.EOF
MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
sql = "SELECT DISTINCT TOP(3) b.collect_dttm " & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Patient%'" & _
            		" AND t.lab_result_txt not like '%specimen%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Patient%'" & _
            		" AND t.lab_result_txt not like '%specimen%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm < dateadd(d,7,'"&objRS1("TxDate")&"') " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVGR','CMVMR','CMVRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"

						Set MindRS = conn_mind.Execute(sql)
					
%>
<td><font size=-2><%=objRS1("TxDate") %></td>
<td><font size=-2><%=objRS1("OrganType") %></td>
<td><font size=-2><%=objRS1("Patientname") %></td>
<td><font size=-2><%=MRN %></td>
<td><font size=-2><%=objRS1("PatientStatus") %></td>
<td><font size=-2><%=objRS1("DeathDate")%></td>
<td><font size=-2><%=objRS1("DonorCMV") %></td>
<%If not MindRS.EOF then

sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVGR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGG = conn_mind.Execute(sql)
            		
 sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVMR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGM = conn_mind.Execute(sql)     
 sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSNA = conn_mind.Execute(sql)              		      		
%>
<td><font size=-2><%= MindRS("collect_dttm") %></td>
<td><font size=-2><%if not MindRSIGG.EOF then response.write MindRSIGG("result_txt") %>&nbsp;</td>
<td><font size=-2><%if not MindRSIGM.EOF then response.write MindRSIGM("result_txt") %>&nbsp;</td>
<td><font size=-2><%if not MindRSNA.EOF then response.write MindRSNA("result_txt") %>&nbsp;</td>
<%MindRSIGG.Close
Set MindRSIGG = Nothing
MindRSIGM.Close
Set MindRSIGM = Nothing
MindRSNA.Close
Set MindRSNA = Nothing %>
    <%MindRS.MoveNext %>
    <%If not MindRS.EOF then
    
                sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVGR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGG = conn_mind.Execute(sql)
            		
                     sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVMR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGM = conn_mind.Execute(sql)  
            		   
                     sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSNA = conn_mind.Execute(sql)   
            		%>
    <td><font size=-2><%= MindRS("collect_dttm") %></td>
    <td><font size=-2><%if not MindRSIGG.EOF then response.write MindRSIGG("result_txt") %>&nbsp;</td>
    <td><font size=-2><%if not MindRSIGM.EOF then response.write MindRSIGM("result_txt") %>&nbsp;</td>
            <td><font size=-2><%if not MindRSNA.EOF then response.write MindRSNA("result_txt") %>&nbsp;</td>
    <%MindRSIGG.Close
        Set MindRSIGG = Nothing
        MindRSIGM.Close
        Set MindRSIGM = Nothing
        MindRSNA.Close
        Set MindRSNA = Nothing %>

         <%MindRS.MoveNext %>
         <%If not MindRS.EOF then
          sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVGR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGG = conn_mind.Execute(sql)
            		
                     sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVMR') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSIGM = conn_mind.Execute(sql)  
            		   
                     sql = "SELECT code=trim(m.mcode), b.collect_dttm,result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND collect_dttm = '"&MindRS("collect_dttm")&"' " & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('CMVRES') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY collect_dttm desc"
            		Set MindRSNA = conn_mind.Execute(sql)   
            		%>
            <td><font size=-2><%= MindRS("collect_dttm") %></td>
            <td><font size=-2><%if not MindRSIGG.EOF then response.write MindRSIGG("result_txt") %>&nbsp;</td>
            <td><font size=-2><%if not MindRSIGM.EOF then response.write MindRSIGM("result_txt") %>&nbsp;</td>
            <td><font size=-2><%if not MindRSNA.EOF then response.write MindRSNA("result_txt") %>&nbsp;</td>
            <%MindRSIGG.Close
                Set MindRSIGG = Nothing
                MindRSIGM.Close
                Set MindRSIGM = Nothing
                MindRSNA.Close
                Set MindRSNA = Nothing %>
          <%else %>   
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
         <%end if %>   
    <%else %>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
    <%end if %>
    
<%else %>
    <%if objRS1("SerologyDate")<=objRS1("TxDate")  or objRS1("CMVSerologyDate")<=objRS1("TxDate") then %>
    <td><font size=-2><%If Len(objRS1("SerologyDate"))>0 then response.write objRS1("SerologyDate")else response.write objRS1("CMVSerologyDate") %></td>
    <td><font size=-2><%=objRS1("CMVIgG") %>&nbsp;</td>
    <td><font size=-2><%=objRS1("CMVIgM") %>&nbsp;</td>
    <td><font size=-2><%=objRS1("CMVAb") %>&nbsp;</td>
   <%else 
        extLabDate=""
        Set rs = Oconn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		        " FROM LabValues" & _
            		        " WHERE PatientID = " & objRS1("PatientID") & _
            		        " AND LabNum in ('59','163','164')" & _
            		        " AND LabDate < dateadd(d,7,'"&objRS1("TxDate")&"') " & _
            		        " AND Len(LabValue) > 0" & _
            		        " ORDER BY LabDate desc")
            		        
            		        %>
        <%If Not rs.EOF Then
        extLabDate=rs("LabDate")%>            		
        <td><font size=-2><%= rs("LabDate") %></td>
                    <% rs.Close
					Set rs = Nothing
		 Set rs = Oconn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		        " FROM LabValues" & _
            		        " WHERE PatientID = " & objRS1("PatientID") & _
            		        " AND LabNum in ('164')" & _
            		        " AND LabDate ='"&extLabDate&"' " & _
            		        " AND Len(LabValue) > 0")%>			
        <td><font size=-2><%if not rs.EOF then response.write rs("LabValue") %>&nbsp;</td>
        <% rs.Close
					Set rs = Nothing
		 Set rs = Oconn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		        " FROM LabValues" & _
            		        " WHERE PatientID = " & objRS1("PatientID") & _
            		        " AND LabNum in ('163')" & _
            		        " AND LabDate ='"&extLabDate&"' " & _
            		        " AND Len(LabValue) > 0")%>	
        <td><font size=-2><%if not rs.EOF then response.write rs("LabValue") %>&nbsp;</td>
        <% rs.Close
					Set rs = Nothing
		 Set rs = Oconn.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		        " FROM LabValues" & _
            		        " WHERE PatientID = " & objRS1("PatientID") & _
            		        " AND LabNum in ('59')" & _
            		        " AND LabDate ='"&extLabDate&"' " & _
            		        " AND Len(LabValue) > 0")%>	
        <td><font size=-2><%if not rs.EOF then response.write rs("LabValue") %>&nbsp;</td>
        <% rs.Close
					Set rs = Nothing%>
        <%else %>
        <td><font size=-2>&nbsp;</td>
        <td><font size=-2>&nbsp;</td>
        <td><font size=-2>&nbsp;</td>
        <td><font size=-2>&nbsp;</td>
        <%end if %>
<%end if %>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<td>&nbsp;</td>
<%end if %>

</tr>
<%

MindRS.Close
Set MindRS = Nothing

objRS1.MoveNext
Loop

%>
</table>
<%'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing

conn_mind.Close
Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>

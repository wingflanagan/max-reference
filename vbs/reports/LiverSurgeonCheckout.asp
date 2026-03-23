<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

<SCRIPT LANGUAGE="JavaScript">
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}


</SCRIPT>


	</head>
	<%  'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS4bis
					Dim objRS5
					Dim objRS6
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim conn_mind
					Dim objParm1
					Dim objParm2
					Dim myMail
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim MRN
					Dim sql
					Dim Result
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim LabFirstDate
					Dim adVarChar
					Dim adDate
                    Dim MindRS
	                Dim jDate
	                Dim iDate
	                Dim PreviousValue
	                Dim objRSedu
	                Dim LabLastDate
	                Dim iloop
	                dim InductionDate
	                Dim immunoName
	                Dim note
	                Dim patno
	                Dim UserRS
	                Dim UserRS1
	                Dim LabTable
	                Dim FullAccess

	                   Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
			        Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                    FullAccess= UserRS("FullAccess")

					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute%>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">



					<p>
					<%



					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>

				<%
			
				    Set objRSedu = Server.CreateObject("ADODB.Recordset")
				    objRSedu.Open "Select * From SurgeonCheckout Where CKID='"&Request.QueryString("VID")&"' " , oConn, 1, 3
          


	If Request.Form("btnSubmit") = "SEND" Then


                    adCmdText = 1

				'Start building the SQL string to update  table
						strSQL = "UPDATE SurgeonCheckout SET "

						'Add the value to the SQL string
						strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
                       	strSQL = strSQL & ", EduAuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
                        strSQL = strSQL & ", EduAuthenticatedDate = '"&Now()&"'"
                        strSQL = strSQL & ", EduUpdates = " &Cint(Request.Form("txtEduUpdates") + 1)

					'Set the Where clause
					strSQL = strSQL & " Where (CKID ='"&Request.QueryString("VID")&"') "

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

        
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select EduUpdates From SurgeonCheckout Where CKID='"&Request.QueryString("VID")&"' " , oConn, 1, 3


					patno = "U"&Replace(objRS2("HospitalNum"),"-","")&"_"&Request.QueryString("VID")&"_"&objRS("EduUpdates")

                    objRS.Close
		            Set objRS = Nothing



			response.write Request.Form("txtNote")
			saveNote Mid(patno,1,8),Request.Form("txtNote"),"TRANO^flex","Transplant Services",objRSedu("CheckoutDate"),"","","","","",""




	elseif Request.Form("btnSubmit") = "Save and Authenticate" or  (Len(objRSedu("EduAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0) then

	                'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE SurgeonCheckout SET "

					'Add the value to the SQL string

					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", CheckoutDate = '"& Cstr(Request.Form("txtCheckoutDate")) & "'"
                    strSQL = strSQL & ", ReadmissionDetails = '"& Cstr(newstr(Request.Form("txtReadmissionDetails")))&"'"
					strSQL = strSQL & ", ClinicalEvents = '"& Cstr(newstr(Request.Form("txtClinicalEvents")))&"'"
					strSQL = strSQL & ", Reoperations = '"& Cstr(newstr(Request.Form("txtReoperations")))&"'"
					strSQL = strSQL & ", BiopsyInfo = '"& Cstr(newstr(Request.Form("txtBiopsyInfo")))&"'"
					strSQL = strSQL & ", ExplantPathInfo = '"& Cstr(newstr(Request.Form("txtExplantPathInfo")))&"'"
					strSQL = strSQL & ", RadiologyInfo = '"& Cstr(newstr(Request.Form("txtRadiologyInfo")))&"'"
					strSQL = strSQL & ", AssmtPlan = '"& Cstr(newstr(Request.Form("txtAssmtPlan")))&"'"
						

					'Set the Where clause
					strSQL = strSQL & " Where CKID ='" & Request.Form("txtCkID")&"' "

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

      
	     Set objRS = Server.CreateObject("ADODB.Recordset")
		objRS.Open "Select * From max_adm.qLiverSurgeonCheckout Where CKID="&Request.QueryString("VID")&" order by TxDate desc " , oConn, 1, 3
	
		%>

	 <form action="LiverSurgeonCheckout.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=Request.QueryString("VID")%>" method=post name=frmDisplay ID="Form1">
		<%if Len(objRS("EduAuthenticatedDate"))>0 and Len(Request.Form("Action"))=0 then%>
			         Authenticated by <%=objRS("EduAuthenticatedBy")%> on <%=objRS("EduAuthenticatedDate")%>
			         <a  href="<%=Session("max2Url")%>notes.aspx?MRN=U<%=objRS2("HospitalNum")%>">See Authenticated Notes in Mindscape</a>
			         <%If objRS("EduAuthenticatedBy")= UserRS("UserName") then %>
			         <input type=submit name="Action" value="Change" ID="Submit13">
			         <%end If%>
	   <%else %>
		<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
	   <%end if %>
		<br><br>
                    <%

                note = "<html>"
				note = note & objRS2("LastName")&", "& objRS2("FirstName")&" "&objRS2("MiddleName") &" U"&objRS2("HospitalNum")&" DOB: "&objRS2("DOB")
				note = note & "<br>UWMC Transplant "&objRSEdu("Program")&" Program - Post-Transplant Checkout Summary Note"
				note = note & "<br>Service Date: "&objRS("CheckoutDate")
				If Len(objRS("EduAuthenticatedDate"))>0  then
				note = note & "<br>MAX Clinic Note authenticated by "&objRS("EduAuthenticatedBy")&", on "&objRS("EduAuthenticatedDate")
				Else
				note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", on "&Date&" "&Time
				End If

                note = note & "<br><br><br><b><font size=+1>Liver Post-Transplant Checkout Summary</font></b><br>"

                note = note & "<br><br><b>Patient Name:</b>"
                note = note & "<br>"&objRS2("LastName")&", "&objRS2("FirstName")&"; "&Left((DateDiff("d",objRS2("DOB"),objRS("CheckoutDate"))/365.25),2)&"yo "
                
                if objRS2("Gender")="F" then
                 note = note &" female"
                 else
                note = note &" male"
                End IF
                
             
                note = note & "<br><br><b>Diagnosis:</b>"
				if Len(objRS("PostBillingDx"))>0 then note = note & "<br>"&objRS("PostBillingDx")
				if Len(objRS("PostPrimDx"))>0 then 	note = note &"<br>"&objRS("PostPrimDx")&"; "
				if Len(objRS("PostPrimDxSpecify"))>0 then note = note &objRS("PostPrimDxSpecify")&"; "
                if Len(objRS("PostSecDx"))>0 then note = note &"<br>"&objRS("PostSecDx")&"; "
                if Len(objRS("PostSecDxSpecify"))>0 then note = note & objRS("PostSecDxSpecify")&"; "
				if Len(objRS("PostOtherDx"))>0 then note = note &"<br>"&objRS("PostOtherDx")&"; "
				if objRS("HCCIncidental") then note = note &"<br>HCC incidental on explant; "
				note = note &"<br>Risk Factors:"
				If objRS("Hosp90DaysPrior")="Yes"  Then note = note &"This patient was hospitalized in the last 90 days prior to transplantation. "
				If objRS("Transferred")="Yes"  Then note = note &"The patient was transferred from another hospital for this transplant. "
				If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1-2" or objRS("Encephalopathy")="3-4" Then note = note &"Encephalopathy, "
				If objRS("Creatinine")="Yes"  Then note = note &"Creatinine => 2.0 mg/dl, "
				If objRS("UncontrolVB")="Yes"  Then note = note &"Uncontrollable Variceal Bleeding,"
				If objRS("MarkMusWasting")="Yes"  Then note = note &"Marked muscle wasting,"
				If objRS("Ascites")="Yes" or objRS("Ascites")="Light"  Then note = note &"Ascites,"
				If objRS("Obesity")="Yes"  Then note = note &"Obesity,"
				If objRS("Ventilator")="Yes"  Then note = note &"On Ventilator,"
				If objRS("TumorFound")="Yes"  Then note = note &"Incidental Tumor found at time of Tx,"
				If objRS("PrevAbdSurg")="Yes"  Then note = note &"Previous Upper Abdominal Surgery,"
				If objRS("BactPeritonitis")="Yes"  Then note = note &"Spontaneous Bacterial Peritonitis,"
				If objRS("Inotropes")="Yes"  Then note = note &"Inotropes for Blood Pressure Support,"
				If objRS("Prothrombin")="Yes"  Then note = note &"Prothrombin Time => 25 seconds,"
				If objRS("Dialysis")="Yes"  Then note = note &"Dialysis,"
				If objRS("PrevNonFunct")="Yes"  Then note = note &" Previous Primary Non-function post-tx,"
				If objRS("PortalVein")="Yes"  Then note = note &"Portal Vein Thrombosis,"
				If objRS("TIPSS")="Yes"  Then note = note &"TIPSS"
				note = note &"<br>Blood type: "&objRS("ABO")
							
				note = note &"<br><br><b>Transplant Info:</b>"
				note = note &"<br>"&objRS("LiverType")&" "&objRS("RecipientCat")&" Date: "&objRS("TxDate")
                note = note &"<br>Admit Date: "&objRS("AdmitDate")&", Discharged Date: "&objRS("DischargeDate")    
                note = note &"<br>PHS increased risk donor: "
                If objRS("LHighRiskDonorViral")="Yes" then 
                note = note &"Yes"	
                else
                note = note &"No"
                end if
                If objRS("BrainDeath") then note = note &"<br>Brain Death Donor: Yes"
                If objRS("Asystole") then note = note &"<br>DCD Donor: Yes"
                If objRS("ExpandedDonor") then note = note &"<br>Expanded Donor: Yes"
                If objRS("LHCV")="POS" then note = note &"<br>Donor HepCab "&objRS("LHCV") &"/ HepCNAT "&objRS("LHCVNAT")
                note = note &"<br>Donor ABO: "&objRS("LABO")
                
                note = note &"<br><br><b>Serology:</b>"
				note = note &"<br>CMV Status: Recipient "&objRS("CMVAb")&", Donor "&objRS("LCMV")
				note = note &"<br>EBV Status: Recipient EBVIgG "&objRS("EBVIgG")&", Donor "&objRS("LEBV")
				note = note &"<br>HepBV Status: Recipient HBsag "&objRS("HBsAg")&", Recipient HBcab "&objRS("HBcAb")&", Donor HBsag "&objRS("LHBsAgV")&", Donor HBcab "&objRS("LHBcAbV")
				note = note &"<br>HepCV Status: Recipient "&objRS("HCAb")&", Donor HCAb "&objRS("LHCV")&", Donor HCNAT "&objRS("LHCVNAT")
				                
                 note = note & "<br><br><b>Immunosuppressant Induction:</b>"
                Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&DateAdd("d",-1,objRS("TxDate"))&"' and '"&objRS("CheckoutDate")&"') and Induction = 1 order by StartDate " , oConn, 1, 3
		        If Not objRS1.EOF then
						note = note & "<Table border=1 cellpadding=0 cellspacing=0 >"
						note = note & "<tr><td>Date</td>"
						        InductionDate = 1/1/1900
					            Do While Not objRS1.EOF

						             if objRS1("StartDate")<> InductionDate then
						             note = note & "<td>"&objRS1("StartDate")&"</td>"
						             InductionDate = objRS1("StartDate")
						             end if

						       objRS1.MoveNext
							      Loop
						 note = note & "</tr>"
						 Set objRS3 = Server.CreateObject("ADODB.Recordset")
					     objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&DateAdd("d",-1,objRS("TxDate"))&"' and '"&objRS("CheckoutDate")&"') and Induction = 1 order by Immuno desc, StartDate" , oConn, 1, 3
					           Do While Not objRS3.EOF
						            note = note & "<tr><td>"&objRS3("Immuno")&"</td>"
    						        ImmunoName=objRS3("Immuno")

						        objRS1.MoveFirst
						        InductionDate = 1/1/1900
					            Do While Not objRS1.EOF
						             If objRS1("StartDate")<> InductionDate then

						             note = note & "<td align=center>"
						             if not objRS3.EOF then
						                   if  objRS3("immuno") = ImmunoName and objRS3("StartDate")=objRS1("StartDate") then
						                    note = note &objRS3("Dose")
						                    immunoName = objRS3("immuno")
						                    objRS3.MoveNext
						                    end if
						              end if
						             note = note & "&nbsp;</td>"
						             InductionDate = objRS1("StartDate")
						             end if

						       objRS1.MoveNext
							      Loop
						    note = note & "</tr>"
						    Loop

						    objRS3.Close
		                    Set objRS3 = Nothing

						   note = note & "</table>"

					    end if

					    objRS1.Close
	                	Set objRS1 = Nothing

                
                note = note &"<br><b>Readmissions:</b><br> "
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>'"&objRS("AdmitDate")&"' and AdmitDate<='"&objRS("CheckoutDate")&"' order by AdmitDate " , oConn, 1, 3 
				Do While not objRS1.EOF	
				note = note &"Admitted on: "&objRS1("AdmitDate")&", discharged on: "&objRS1("DischargeDate")
				if len(objRS1("Indication"))>0 then note = note &" for: "&objRS1("Indication")
				note = note &"<br>"
				objRS1.MoveNext
						Loop
				objRS1.Close
	                	Set objRS1 = Nothing
	            If Len(objRS("ReadmissionDetails"))>0 then    	
	            note = note &Replace(objRS("ReadmissionDetails"),vbCrLf,"<BR>") 	
	            End If
				note = note & "<br><br><b>Clinical Events/Rejection:</b><br> " 
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and EventDate>'"&objRS("AdmitDate")&"' and EventDate<='"&objRS("CheckoutDate")&"' Order by EventDate " , oConn, 1, 3 
				Do While not objRS1.EOF	
				note = note & "on "&objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&"; "&objRS1("Treatment")&" "& objRS1("OtherTreatment")&"<br>"
				objRS1.MoveNext
						Loop
				objRS1.Close
	                	Set objRS1 = Nothing
	             If Len(objRS("ClinicalEvents"))>0 then    	
	              note = note &Replace(objRS("ClinicalEvents"),vbCrLf,"<BR>")
	             End If 
	            
				note = note & "<br><br><b>Re-Operations/Interventions:</b>"
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate>'"&objRS("TxDate")&"' and ServiceDate<='"&objRS("CheckoutDate")&"' order by ServiceDate " , oConn, 1, 3 
					Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3
							note = note & "<br>on "&objRS1("ServiceDate")&": "& objRS3("CPT")
							objRS3.Close
							Set objRS3 = Nothing

							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3
							note = note & "<br>on "&objRS1("ServiceDate")&": "& objRS4bis("CPT")
							objRS4bis.Close
							Set objRS4bis = Nothing

							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3
							note = note & "<br>on "&objRS1("ServiceDate")&": "& objRS5("CPT")
							objRS5.Close
							Set objRS5 = Nothing

							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3
							note = note & "<br>on "&objRS1("ServiceDate")&": "& objRS6("CPT")
							objRS6.Close
							Set objRS6 = Nothing

							End If

							If Len(objRS1("Other"))>0 Then
							note = note & "<br>on "&objRS1("ServiceDate")&": "& objRS1("Other")
							End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing	
				 If Len(objRS("Reoperations"))>0 then		
				note = note & "<br>"&Replace(objRS("Reoperations"),vbCrLf,"<BR>")	
				End if	
                
              
				note = note & "<br><br><b>Pathology Information:</b>"
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type = 'Biopsy performed' and  EventDate>'"&objRS("AdmitDate")&"' and EventDate<='"&objRS("CheckoutDate")&"' Order by EventDate " , oConn, 1, 3 
					Do While not objRS1.EOF	
					note = note & "<br>on "&objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&"; "&objRS1("Treatment")&" "& objRS1("OtherTreatment")
					objRS1.MoveNext
						Loop
					objRS1.Close
	                	Set objRS1 = Nothing
	            If Len(objRS("ExplantPathInfo"))>0 then	
	            note = note & "<br>Explant: "&Replace(objRS("ExplantPathInfo"),vbCrLf,"<BR>")	
				End if    	
	            If Len(objRS("BiopsyInfo"))>0 then	
	            note = note & "<br>Biopsy: "&Replace(objRS("BiopsyInfo"),vbCrLf,"<BR>")	
				End if
	           
				
				If Len(objRS("RadiologyInfo"))>0 then		
				note = note & "<br><br><b>Imaging Studies:</b><br>"&Replace(objRS("RadiologyInfo"),vbCrLf,"<BR>")	
				End if
				
				note = note & "<br><br><b>Current Immunosuppression:</b><br>"
				
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null) order by StartDate" , oConn, 1, 3
				If objRS1.EOF then
							note = note & "None"
				End If
				Do While Not objRS1.EOF
					note = note & "start on "&objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")&"<br>"
				objRS1.MoveNext
							Loop
					objRS1.Close
					Set objRS1 = Nothing

                If Len(objRS("AssmtPlan"))>0 then
                note = note & "<br><br><b>Assessment/Plan:</b>"
                note = note & "<br>"&Replace(objRS("AssmtPlan"),vbCrLf,"<BR>")
                End If


				            note = note &"<br><br><br><b>Signature Line</b>"
							If Len(objRS("EduAuthenticatedDate"))>0  then
				            note = note &"<br>Electronically Reviewed/Signed On: "&objRS("EduAuthenticatedDate")
							note = note &"<br>________________________________________________"
							note = note &"<br>By "&objRS("EduAuthenticatedBy")
							Else
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							End If
							note = note &"<br>Transplant Surgeon, UWMC Transplant Services<br>Box 356175<br>Seattle, WA"
				            note = note &"</html>"
							Response.Write note%>


			                <input type="hidden" name="txtNote" value="<%=note%>" >
			                <input type="hidden" name="txtCheckoutDate" value="<%=objRS("CheckoutDate")%>" >
			                <input type="hidden" name="txtEduUpdates" value="<%=objRS("EduUpdates")%>" >
	                        </form>



			<%'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing


	else

	        If Request.Form("Action") = "Update" Then


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE SurgeonCheckout SET "

					'Add the value to the SQL string

					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", CheckoutDate = '"& Cstr(Request.Form("txtCheckoutDate")) & "'"
                    strSQL = strSQL & ", ReadmissionDetails = '"& Cstr(newstr(Request.Form("txtReadmissionDetails")))&"'"
					strSQL = strSQL & ", ClinicalEvents = '"& Cstr(newstr(Request.Form("txtClinicalEvents")))&"'"
					strSQL = strSQL & ", Reoperations = '"& Cstr(newstr(Request.Form("txtReoperations")))&"'"
					strSQL = strSQL & ", BiopsyInfo = '"& Cstr(newstr(Request.Form("txtBiopsyInfo")))&"'"
					strSQL = strSQL & ", ExplantPathInfo = '"& Cstr(newstr(Request.Form("txtExplantPathInfo")))&"'"
					strSQL = strSQL & ", RadiologyInfo = '"& Cstr(newstr(Request.Form("txtRadiologyInfo")))&"'"
					strSQL = strSQL & ", AssmtPlan = '"& Cstr(newstr(Request.Form("txtAssmtPlan")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where CKID ='" & Request.Form("txtCkID")&"' "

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

					

                End If

        

' *******************************************************************************************************
' * Step1: Display the Clinical status data of a selected recipient from scroll bar
' *******************************************************************************************************

                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From max_adm.qLiverSurgeonCheckout where CKID='"&Request.QueryString("VID")&"' " , oConn, 1, 3
					
%>

				
				<b><font size="+1">Liver Post-Transplant Checkout Summary</font></b>
				<form action="LiverSurgeonCheckout.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=objRS("CKID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
                <p>   
                <font face="Arial Black"><br>Checkout Date<font color="Red">*</font>: </font><input type=text name="txtCheckoutDate" onBlur="validate_date(this,'Checkout Date')"  size=10 value=<%=objRS("CheckoutDate")%>>
               			
				<br><font face="Arial Black"><br>Patient Name: </font>
				<br><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "%> <%=objRS2("MiddleName")%>; <%=Left((DateDiff("d",objRS2("DOB"),objRS("CheckoutDate"))/365.25),2)%>yo<%If objRS2("Gender")="F" then response.write ", Female" else response.write ", Male"%>
				<br>
				<br><font face="Arial Black">Diagnosis:</font>
				<%if Len(objRS("PostBillingDx"))>0 then response.write "<br>"&objRS("PostBillingDx")&"; "%>
				<%if Len(objRS("PostPrimDx"))>0 then response.write "<br>"&objRS("PostPrimDx")&"; "%>
                <%if Len(objRS("PostPrimDxSpecify"))>0 then response.write objRS("PostPrimDxSpecify")&"; "%>
                <%if Len(objRS("PostSecDx"))>0 then response.write "<br>"&objRS("PostSecDx")&"; "%>
                <%if Len(objRS("PostSecDxSpecify"))>0 then response.write objRS("PostSecDxSpecify")&"; "%>
				<%if Len(objRS("PostOtherDx"))>0 then response.write "<br>"&objRS("PostOtherDx")&"; "%>
				<%if objRS("HCCIncidental") then response.write "<br>HCC incidental on explant; "%>
				<br>Risk Factors:
				<%If objRS("Hosp90DaysPrior")="Yes"  Then response.write "This patient was hospitalized in the last 90 days prior to transplantation. "%>
				<%If objRS("Transferred")="Yes"  Then response.write "The patient was transferred from another hospital for this transplant. "%>
										<%If objRS("Encephalopathy")="Yes" or objRS("Encephalopathy")="1-2" or objRS("Encephalopathy")="3-4" Then response.write"Encephalopathy, "%>
										<%If objRS("Creatinine")="Yes"  Then response.write"Creatinine => 2.0 mg/dl, "%>
										<%If objRS("UncontrolVB")="Yes"  Then response.write"Uncontrollable Variceal Bleeding,"%>
										<%If objRS("MarkMusWasting")="Yes"  Then response.write"Marked muscle wasting,"%>
										<%If objRS("Ascites")="Yes" or objRS("Ascites")="Light"  Then response.write"Ascites,"%>
										<%If objRS("Obesity")="Yes"  Then response.write"Obesity,"%>
										<%If objRS("Ventilator")="Yes"  Then response.write"On Ventilator,"%>
										<%If objRS("TumorFound")="Yes"  Then response.write"Incidental Tumor found at time of Tx,"%>
										<%If objRS("PrevAbdSurg")="Yes"  Then response.write"Previous Upper Abdominal Surgery,"%>
										<%If objRS("BactPeritonitis")="Yes"  Then response.write"Spontaneous Bacterial Peritonitis,"%>
										<%If objRS("Inotropes")="Yes"  Then response.write"Inotropes for Blood Pressure Support,"%>
										<%If objRS("Prothrombin")="Yes"  Then response.write"Prothrombin Time => 25 seconds,"%>
										<%If objRS("Dialysis")="Yes"  Then response.write"Dialysis,"%>
										<%If objRS("PrevNonFunct")="Yes"  Then response.write" Previous Primary Non-function post-tx,"%>
										<%If objRS("PortalVein")="Yes"  Then response.write"Portal Vein Thrombosis,"%>
										<%If objRS("TIPSS")="Yes"  Then response.write"TIPSS"%>
				<br>Blood type: <%=objRS("ABO")%>						
								
				<br>
				<br><font face="Arial Black">Transplant Info:</font>
				<br><%=objRS("LiverType")&" "&objRS("RecipientCat") %> Date: <%=objRS("TxDate")%>
                <br>Admit Date: <%=objRS("AdmitDate") %>, Discharged Date: <%=objRS("DischargeDate") %>     
                <br>PHS increased risk donor: <%If objRS("LHighRiskDonorViral")="Yes" then response.Write "Yes" else response.Write "No"%>		
                <%If objRS("BrainDeath") then response.write "<br>Brain Death Donor: Yes"%>
                <%If objRS("Asystole") then response.write "<br>DCD Donor: Yes"%>
                <%If objRS("ExpandedDonor") then response.write "<br>Expanded Donor: Yes" %>
                <%If objRS("LHCV")="POS" then response.write "<br>Donor HCab "&objRS("LHCV") &"/ HCNAT "&objRS("LHCVNAT") %>
                <br>Donor ABO: <%=objRS("LABO") %>
                <br>
				<br><font face="Arial Black">Serology:</font>
				<br>CMV Status: Recipient <%=objRS("CMVAb") %>, Donor <%=objRS("LCMV") %>
				<br>EBV Status: Recipient EBVIgG <%=objRS("EBVIgG") %>, Donor <%=objRS("LEBV") %>
				<br>HepBV Status: Recipient HBsag <%=objRS("HBsAg") %>, Recipient HBcab <%=objRS("HBcAb") %>, Donor HBsag <%=objRS("LHBsAgV") %>, Donor HBcab <%=objRS("LHBcAbV") %>
				<br>HepCV Status: Recipient <%=objRS("HCAb") %>, Donor HCab <%=objRS("LHCV") %>, Donor HCNAT <%=objRS("LHCVNAT") %>
				<br>
				<br><font face="Arial Black">Immunosuppression Induction:</font>    
				<br>
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&objRS("TxDate")&"' and '"&objRS("CheckoutDate")&"') and Induction = 1 order by StartDate" , oConn, 1, 3
					    If Not objRS1.EOF then  %>
						<Table border=1 cellpadding="0" cellspacing="0" >
						    <tr><td bgcolor="#dbdbdb">Date</td>

						        <%InductionDate = 1/1/1900%>
					            <%Do While Not objRS1.EOF%>


						             <%if objRS1("StartDate")<> InductionDate then %>
						             <td><%=objRS1("StartDate") %></td>
						             <%InductionDate = objRS1("StartDate")%>
						             <%end if %>


						        <%objRS1.MoveNext
							      Loop %>

						    </tr>
						    <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
					            objRS3.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StartDate between '"&objRS("TxDate")&"' and '"&objRS("CheckoutDate")&"') and Induction = 1 order by Immuno desc, StartDate" , oConn, 1, 3
					            %>

					             <%Do While Not objRS3.EOF%>
						             <tr><td bgcolor="#dbdbdb"><%=objRS3("Immuno")%></td>

						        <%ImmunoName=objRS3("Immuno")  %>

						        <%objRS1.MoveFirst
						        InductionDate = 1/1/1900%>
					            <%Do While Not objRS1.EOF%>


						             <%if objRS1("StartDate")<> InductionDate then %>

						             <td> <%if not objRS3.EOF then%>
						                      <%if  objRS3("immuno") = ImmunoName and objRS3("StartDate")=objRS1("StartDate") then%>
						                      <%=objRS3("Dose")%>
						                     <%immunoName = objRS3("immuno") %>
						                     <% objRS3.MoveNext%>
						                     <%end if %>
						                  <%end if %>
						             </td>

						             <%InductionDate = objRS1("StartDate")%>
						             <%end if %>


						        <%objRS1.MoveNext
							      Loop %>

						    </tr>
						    <%Loop

						    objRS3.Close
		                    Set objRS3 = Nothing%>


						    </table>

					    <%end if

					    objRS1.Close
	                	Set objRS1 = Nothing%>
				<br><font face="Arial Black">Readmissions:</font> 
				<br>
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From InPatients Where PatientID="&Request.QueryString("ID")&" and AdmitDate>'"&objRS("AdmitDate")&"' and AdmitDate<='"&objRS("CheckoutDate")&"' order by AdmitDate " , oConn, 1, 3 %>
					<%Do While not objRS1.EOF%>	
					Admitted on: <%= objRS1("AdmitDate")%>, discharged on: <%=objRS1("DischargeDate") %> <%if len(objRS1("Indication"))>0 then response.write " for: "&objRS1("Indication")%><br>
					<%objRS1.MoveNext
						Loop%>
					<%objRS1.Close
	                	Set objRS1 = Nothing%>
	            <textarea rows=5 cols=75 name=txtReadmissionDetails><%=objRS("ReadmissionDetails")%></textarea>    	
				<br>
				<br><font face="Arial Black">Clinical Events/Rejection:</font>  
				<br>
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and EventDate>'"&objRS("AdmitDate")&"' and EventDate<='"&objRS("CheckoutDate")&"' Order by EventDate " , oConn, 1, 3 %>
					<%Do While not objRS1.EOF%>	
					on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&"; "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%><br>
					<%objRS1.MoveNext
						Loop%>
					<%objRS1.Close
	                	Set objRS1 = Nothing%>
	            <textarea rows=5 cols=75 name=txtClinicalEvents><%=objRS("ClinicalEvents")%></textarea>    	
				<br>
				<br><font face="Arial Black">Re-Operations/Interventions:</font>
				
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From OtherProc Where PatientID="&Request.QueryString("ID")&" and ServiceDate>'"&objRS("TxDate")&"' and ServiceDate<='"&objRS("CheckoutDate")&"' order by ServiceDate " , oConn, 1, 3 %>
					<%Do While Not objRS1.EOF
							If Len(objRS1("Proc1"))>0 Then
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc1")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS3("CPT")%>
							<%objRS3.Close
							Set objRS3 = Nothing

							End If

							If Len(objRS1("Proc2"))>0 Then
							Set objRS4bis =  Server.CreateObject("ADODB.Recordset")
							objRS4bis.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc2")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS4bis("CPT")%>
							<%objRS4bis.Close
							Set objRS4bis = Nothing

							End If

							If Len(objRS1("Proc3"))>0 Then
							Set objRS5 =  Server.CreateObject("ADODB.Recordset")
							objRS5.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc3")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS5("CPT")%>
							<%objRS5.Close
							Set objRS5 = Nothing

							End If

							If Len(objRS1("Proc4"))>0 Then
							Set objRS6 =  Server.CreateObject("ADODB.Recordset")
							objRS6.Open "Select Code, CPT from CPTCodes where Code="&objRS1("Proc4")&" ", Oconn, 1, 3%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS6("CPT")%>
							<%objRS6.Close
							Set objRS6 = Nothing

							End If

							If Len(objRS1("Other"))>0 Then%>
							<br>on <%=objRS1("ServiceDate")&": "& objRS1("Other")%>
							<%End If

						objRS1.MoveNext

						Loop

						'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>		
                 <textarea rows=5 cols=75 name=txtReoperations><%=objRS("Reoperations")%></textarea>    	
				<br>   
				<br><font face="Arial Black">Pathology Information:</font>
				<br>
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and Type = 'Biopsy performed' and  EventDate>'"&objRS("AdmitDate")&"' and EventDate<='"&objRS("CheckoutDate")&"' Order by EventDate " , oConn, 1, 3 %>
					<%Do While not objRS1.EOF%>	
					on <%=objRS1("EventDate")&" for "&objRS1("Category")&": "& objRS1("Type")&" "& objRS1("OtherType")&"; "&objRS1("Treatment")&" "& objRS1("OtherTreatment")%><br>
					<%objRS1.MoveNext
						Loop%>
					<%objRS1.Close
	                	Set objRS1 = Nothing%>
	            Explant: <textarea rows=2 cols=60 name=txtExplantPathInfo><%=objRS("ExplantPathInfo")%></textarea>    	    	
	            <br>Biopsy: <textarea rows=2 cols=60 name=txtBiopsyInfo><%=objRS("BiopsyInfo")%></textarea>    	
				<br>  
				
				<br><font face="Arial Black">Imaging Studies:</font>
				<br>
				<textarea rows=5 cols=75 name=txtRadiologyInfo><%=objRS("RadiologyInfo")%></textarea>    	
				<br>  
				<br><font face="Arial Black">Current Immunosuppression:</font>
				<br>
				<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null) order by StartDate" , oConn, 1, 3%>
				<%If objRS1.EOF then
							response.write"None"
				End If%>
				<%Do While Not objRS1.EOF%>
					start on <%=objRS1("StartDate")&": "&objRS1("Immuno")&" at: "&objRS1("Dose")&" "&objRS1("Frequency")%><br>
				<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
				<br><font face="Arial Black">Assessment/Plan:</font>
			    <br><textarea rows=10 cols=75 name=txtAssmtPlan><%=objRS("AssmtPlan")%></textarea>
						
						<hr color="#191995">
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
						<td>
						<%If FullAccess then%>

					    <input type=hidden name="txtCkID" value="<%=objRS("CKID")%>" >
					  
					    <input type=submit name=btnSubmit value="Save" >
					    <input type=submit name=btnSubmit value="Save and Authenticate" ></form></td>

			            <%End If%>
			            </td></tr>
					</table>

					<br>

			<%



		'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing

End If

        'Close and dereference database objects
		objRSedu.Close
		Set objRSedu = Nothing

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		UserRS.Close
		Set UserRS=Nothing
		UserRS1.Close
		Set UserRS1=Nothing

        conn_mind.Close
		Set conn_mind = Nothing

		oConn.Close
		Set oConn = Nothing%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


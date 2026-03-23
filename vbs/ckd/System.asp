<%Option Explicit%>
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

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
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
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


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

					Set objRS2 = objCmd2.Execute
					%>
			<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
				
			<%


' *******************************************************************************************************
' * Step1: Display the Med History data of a selected patient
' *******************************************************************************************************
			
			If Request.Form("Action") = "Update" Then
				'Set required variables
					adCmdText = 1
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from CKDClinic Where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3
				
				Do While not objRS1.EOF	
				If ISNULL(objRS1("AuthenticatedBy")) then 
					'Start building the SQL string to update cdkclinic table
					strSQL = "UPDATE CKDClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", InitialReason = '"& Cstr(newstr(Request.Form("txtInitialReason"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ReturnReason = '"& Cstr(newstr(Request.Form("txtReturnReason"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ProblemReason = '"& Cstr(newstr(Request.Form("txtProblemReason"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Infection = '"& Cstr(newstr(Request.Form("txtInfection"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Nausea = '"& Cstr(newstr(Request.Form("txtNausea"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Anorexia = '"& Cstr(newstr(Request.Form("txtAnorexia"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Vomiting = '"& Cstr(newstr(Request.Form("txtVomiting"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", WeightChange = '"& Cstr(newstr(Request.Form("txtWeightChange"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Itching = '"& Cstr(newstr(Request.Form("txtItching"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Fatigue = '"& Cstr(newstr(Request.Form("txtFatigue"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ShortBreath = '"& Cstr(newstr(Request.Form("txtShortBreath"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ChestPain = '"& Cstr(newstr(Request.Form("txtChestPain"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Lightheadedness = '"& Cstr(newstr(Request.Form("txtLightheadedness"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Fevers = '"& Cstr(newstr(Request.Form("txtFevers"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Sweating = '"& Cstr(newstr(Request.Form("txtSweating"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Diarrhea = '"& Cstr(newstr(Request.Form("txtDiarrhea"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ",  NSAID = '"& Cstr(newstr(Request.Form("txtNSAID"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", Statement = '"& Cstr(newstr(Request.Form("txtStatement"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesNausea = '"& Cstr(newstr(Request.Form("txtDeniesNausea"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesAnorexia = '"& Cstr(newstr(Request.Form("txtDeniesAnorexia"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesVomiting = '"& Cstr(newstr(Request.Form("txtDeniesVomiting"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesWeightChange = '"& Cstr(newstr(Request.Form("txtDeniesWeightChange"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesItching = '"& Cstr(newstr(Request.Form("txtDeniesItching"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesFatigue = '"& Cstr(newstr(Request.Form("txtDeniesFatigue"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesShortBreath = '"& Cstr(newstr(Request.Form("txtDeniesShortBreath"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesChestPain = '"& Cstr(newstr(Request.Form("txtDeniesChestPain"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesLightheadedness = '"& Cstr(newstr(Request.Form("txtDeniesLightheadedness"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesFevers = '"& Cstr(newstr(Request.Form("txtDeniesFevers"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesSweating = '"& Cstr(newstr(Request.Form("txtDeniesSweating"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesDiarrhea = '"& Cstr(newstr(Request.Form("txtDeniesDiarrhea"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesNSAID = '"& Cstr(newstr(Request.Form("txtDeniesNSAID"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", DeniesStatement = '"& Cstr(newstr(Request.Form("txtDeniesStatement"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", ReviewNegative = '"& Cstr(newstr(Request.Form("txtReviewNegative"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CKDStage = '"& Cstr(newstr(Request.Form("txtCKDStage"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CKDCause = '"& Cstr(newstr(Request.Form("txtCKDCause"&objRS1("CKDID"))))&"'"
					strSQL = strSQL & ", CKDBiopsy = '"& Cstr(newstr(Request.Form("txtCKDBiopsy"&objRS1("CKDID"))))&"'"
					  
					'Set the Where clause
					strSQL = strSQL & " Where (CKDID =" & objRS1("CKDID")&") "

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
					
		'If Calcul PHQ score is hit
					
					If Request.Form("btnSubmit")="Calcul" and Len(Request.Form("txtPHQDate"&objRS1("CKDID")))>0 and Len(Request.Form("txtInterest"&objRS1("CKDID")))>0 and Len(Request.Form("txtFeelDown"&objRS1("CKDID")))>0 and Len(Request.Form("txtSleepPb"&objRS1("CKDID")))>0 and Len(Request.Form("txtFeelTired"&objRS1("CKDID")))>0 and Len(Request.Form("txtAppetitePb"&objRS1("CKDID")))>0 and Len(Request.Form("txtFeelBad"&objRS1("CKDID")))>0 and Len(Request.Form("txtConcentrationPb"&objRS1("CKDID")))>0 and Len(Request.Form("txtMovingPb"&objRS1("CKDID")))>0 and Len(Request.Form("txtDeathThoughts"&objRS1("CKDID")))>0 Then
					
					     
					       
					        'Start building the SQL string
					strInsert = "Insert into CKDPHQ9 (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", PHQDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtPHQDate"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", Interest"
					strValues = strValues &", '"& Cstr(Request.Form("txtInterest"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", FeelDown"
					strValues = strValues &", '"& Cstr(Request.Form("txtFeelDown"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", SleepPb"
					strValues = strValues &", '"& Cstr(Request.Form("txtSleepPb"&objRS1("CKDID")))& "' "
					
					strInsert = strInsert & ", FeelTired"
					strValues = strValues &", '"& Cstr(Request.Form("txtFeelTired"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", AppetitePb"
					strValues = strValues &", '"& Cstr(Request.Form("txtAppetitePb"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", FeelBad"
					strValues = strValues &", '"& Cstr(Request.Form("txtFeelBad"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", ConcentrationPb"
					strValues = strValues &", '"& Cstr(Request.Form("txtConcentrationPb"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", MovingPb"
					strValues = strValues &", '"& Cstr(Request.Form("txtMovingPb"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", DeathThoughts"
					strValues = strValues &", '"& Cstr(Request.Form("txtDeathThoughts"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", Score"
					strValues = strValues &", '"& Cstr(Cint(Request.Form("txtInterest"&objRS1("CKDID")))+Cint(Request.Form("txtFeelDown"&objRS1("CKDID")))+Cint(Request.Form("txtSleepPb"&objRS1("CKDID")))+Cint(Request.Form("txtFeelTired"&objRS1("CKDID")))+Cint(Request.Form("txtAppetitePb"&objRS1("CKDID")))+Cint(Request.Form("txtFeelBad"&objRS1("CKDID")))+Cint(Request.Form("txtConcentrationPb"&objRS1("CKDID")))+Cint(Request.Form("txtMovingPb"&objRS1("CKDID")))+Cint(Request.Form("txtDeathThoughts"&objRS1("CKDID")))) & "' "

					
					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					End IF
					
		'Update all the problems on the problem list
		
		            Set objRS3 = Server.CreateObject("ADODB.Recordset")
			        objRS3.Open "Select * from CKDPbList Where (CKDID =" &objRS1("CKDID")&") ", oConn, 1, 3	
			        
			        Do While not objRS3.EOF			
			          
			                    'Start building the SQL string to update cdkclinic table
				            	strSQL = "UPDATE CKDPbList SET "

					            'Add the value to the SQL string
					             strSQL = strSQL & " Problem = '"& Cstr(newstr(Request.Form("txtProblem"&objRS3("PbID"))))&"'"
					             strSQL = strSQL & ", OrderNum = '"& Cstr(Request.Form("txtOrderNum"&objRS3("PbID")))&"'"
					            					           
					            'Set the Where clause
					            strSQL = strSQL & " Where (PbID =" & objRS3("PbID")&") "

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
					            
			        
			        objRS3.MoveNext
			    	Loop
				    objRS3.Close
					Set objRS3 = Nothing
					
		'If a new problem is entered on the problem list			
					
					If Len(Request.Form("txtNewProblem"&objRS1("CKDID")))>0 then
					     
					       
					        'Start building the SQL string
					strInsert = "Insert into CKDPbList (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					strInsert = strInsert & ", CKDID"
					strValues = strValues &", '"& Cstr(objRS1("CKDID")) & "' "
					
					strInsert = strInsert & ", Problem"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewProblem"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", OrderNum"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewOrderNum"&objRS1("CKDID"))) & "' "
					
									
					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					End IF
					
					
					If Len(Request.Form("txtNewProblem2"&objRS1("CKDID")))>0 then
					     
					       
					        'Start building the SQL string
					strInsert = "Insert into CKDPbList (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					strInsert = strInsert & ", CKDID"
					strValues = strValues &", '"& Cstr(objRS1("CKDID")) & "' "
					
					strInsert = strInsert & ", Problem"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewProblem2"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", OrderNum"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewOrderNum2"&objRS1("CKDID"))) & "' "
					
									
					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					End IF
					
					If Len(Request.Form("txtNewProblem3"&objRS1("CKDID")))>0 then
					     
					       
					        'Start building the SQL string
					strInsert = "Insert into CKDPbList (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					strInsert = strInsert & ", CKDID"
					strValues = strValues &", '"& Cstr(objRS1("CKDID")) & "' "
					
					strInsert = strInsert & ", Problem"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewProblem3"&objRS1("CKDID"))) & "' "
					
					strInsert = strInsert & ", OrderNum"
					strValues = strValues &", '"& Cstr(Request.Form("txtNewOrderNum3"&objRS1("CKDID"))) & "' "
					
									
					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing
					
					End IF
					
					
				End If
				objRS1.MoveNext
				Loop
				objRS1.Close
					Set objRS1 = Nothing

			End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from CKDClinic Where (PatientID =" & Request.QueryString("ID")&") order by VisitDate desc", oConn, 1, 3
					%>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>	<form action="system.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
								
								<input type="submit" name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								
						</tr>
					</table>
						<hr>
	<%Do While not objRS.EOF%>	
			<%If Len(objRS("AuthenticatedBy"))>0 then%>		
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>	<td  colspan="3"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<%If objRS("ClinicType")="Initial" then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3
					%>
						<tr>	<td  colspan="3"><font face="Arial Black">Consult requested 
						<%If not objRS1.EOF then%>
						by Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
							<%If Len(objRS1("Address1"))>0 then%>
								 of <%=objRS1("Address1")&", "&objRS1("City")&" "&objRS1("sTATE")%>
								<%Else%>
								of <%=objRS1("City")&" "&objRS1("STATE")%>
								<%End IF%>
						<%end IF%>		
						<%objRS1.Close
							Set objRS1 = Nothing%>
						 for <%=objRS2("PatientAge")%>-year old 
						 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						 for management of chronic kidney disease and <%=objRS("InitialReason")%></font></td>
						</tr>
						<%End IF%>
						<%If objRS("ClinicType")="Return" then%>
						<tr><td  colspan="3"><font face="Arial Black">Returns to Clinic for follow-up of management of chronic kidney disease and <%=objRS("ReturnReason")%></font></td>
						</tr>
						<%end If%>
						
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						

						<tr>	<td width="20%" ><p><font face="Arial Black">Interval History</font></p></td>
							<td width="80%"><%=objRS("ProblemReason")%></td>
						</tr>
						<tr><td></td>
						    <td>Infection since last seen:  <%=objRS("Infection")%>
							</td></tr>
						<tr>
						</table>
					
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="2" ><p><font face="Arial Black">Review of Systems</font></p></td>
							
						</tr>
						<tr><td width="10%"></td>
							<td width="90%"><b>Patient endorses:</b>
								<% If objRS("Nausea")="Yes" Then Response.Write "<br />Nausea"%> 
							    <% If objRS("Anorexia")="Yes" Then Response.Write "<br />Anorexia"%> 
							    <% If objRS("Vomiting")="Yes" Then Response.Write "<br />Vomiting"%>
							    <% If objRS("WeightChange")="Yes" Then Response.Write "<br />Weight change"%>
							    <% If objRS("Itching")="Yes" Then Response.Write "<br />Itching"%> 
							    <% If objRS("Fatigue")="Yes" Then Response.Write "<br />Fatigue"%> 
							    <% If objRS("ShortBreath")="Yes" Then Response.Write "<br />Breath shortness"%> 
							    <% If objRS("ChestPain")="Yes" Then Response.Write "<br />Chest pain with exertion"%> 
							    <% If objRS("Lightheadedness")="Yes" Then Response.Write "<br />Lightheadedness"%> 
							    <% If objRS("Fevers")="Yes" Then Response.Write "<br />Recent fevers"%> 
							    <% If objRS("Sweating")="Yes" Then Response.Write "<br />Chills or sweat"%> 
							    <% If objRS("Diarrhea")="Yes" Then Response.Write "<br />Diarrhea"%>
							    <% If objRS("NSAID")="Yes" Then Response.Write "<br />NSAID use"%>
					    	</td>
							
						    </tr>    
					   
										
								<tr>	<td ></td>
							        <td>Other: <br /><%=objRS("Statement")%></td>
						</tr>		
						<tr><td width="10%"></td>
							<td width="90%"><b>Patient denies: </b>
							
							    <% If objRS("deniesNausea")="Yes" Then Response.Write "<br />Nausea"%> 
							    <% If objRS("deniesAnorexia")="Yes" Then Response.Write "<br />Anorexia"%> 
							    <% If objRS("deniesVomiting")="Yes" Then Response.Write "<br />Vomiting"%>
							    <% If objRS("deniesWeightChange")="Yes" Then Response.Write "<br />Weight change"%>
							    <% If objRS("deniesItching")="Yes" Then Response.Write "<br />Itching"%> 
							    <% If objRS("deniesFatigue")="Yes" Then Response.Write "<br />Fatigue"%> 
							    <% If objRS("deniesShortBreath")="Yes" Then Response.Write "<br />Breath shortness"%> 
							    <% If objRS("deniesChestPain")="Yes" Then Response.Write "<br />Chest pain with exertion"%> 
							    <% If objRS("deniesLightheadedness")="Yes" Then Response.Write "<br />Lightheadedness"%> 
							    <% If objRS("deniesFevers")="Yes" Then Response.Write "<br />Recent fevers"%> 
							    <% If objRS("deniesSweating")="Yes" Then Response.Write "<br />Chills or sweat"%> 
							    <% If objRS("deniesDiarrhea")="Yes" Then Response.Write "<br />Diarrhea"%>
							    <% If objRS("deniesNSAID")="Yes" Then Response.Write "<br />NSAID use"%>
						</td>
						</tr>    
					   	<tr>	<td ></td>
							    <td>Other: <br /><%=objRS("DeniesStatement")%></td>
						</tr>	
						<tr> <td colspan="2" ><input type=checkbox <% If objRS("ReviewNegative")="Yes" Then Response.Write "CHECKED"%> >Other than above, remaining review of systems is negative</td>
									
							</tr>
						<tr><td><br /></td></tr>	
						
						 <tr><td colspan="2" ><p><font face="Arial Black">Patient Health Questionnaire (PHQ-9) - Depression score</font></p></td>
							
						</tr>  
						<tr><td colspan="2">
						
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">1.Little interest in things<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">2.Feeling down<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">3.Sleep disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">4.Feeling tired<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">5.Appetite disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">6.Feeling bad<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">7.Trouble concentrating<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">8.Moving or speaking disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">9.Death thoughts<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Score <i>(All 9 levels to be entered)</i></td>
						</tr>
						
				    	
			
						<%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
			        	objRS1.Open "Select * from CKDPHQ9 Where (PatientID =" & Request.QueryString("ID")&") and PHQDate <= '"&objRS("VisitDate")&"' ", oConn, 1, 3
						Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("PHQDate")%></td>
							<td align="center">
							        <%if objRS1("Interest")=0 then response.write "Level 0"%>
							        <%if objRS1("Interest")=1 then response.write "Level 1"%>
									<%if objRS1("Interest")=2 then response.write "Level 2"%>
									<%if objRS1("Interest")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelDown")=0 then response.write "Level 0"%>
									<%if objRS1("FeelDown")=1 then response.write "Level 1"%>
									<%if objRS1("FeelDown")=2 then response.write "Level 2"%>
									<%if objRS1("FeelDown")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("SleepPb")=0 then response.write "Level 0"%>
							        <%if objRS1("SleepPb")=1 then response.write "Level 1"%>
									<%if objRS1("SleepPb")=2 then response.write "Level 2"%>
									<%if objRS1("SleepPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelTired")=0 then response.write "Level 0"%>
									<%if objRS1("FeelTired")=1 then response.write "Level 1"%>
									<%if objRS1("FeelTired")=2 then response.write "Level 2"%>
									<%if objRS1("FeelTired")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("AppetitePb")=0 then response.write "Level 0"%>
									<%if objRS1("AppetitePb")=1 then response.write "Level 1"%>
									<%if objRS1("AppetitePb")=2 then response.write "Level 2"%>
									<%if objRS1("AppetitePb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelBad")=0 then response.write "Level 0"%>
							        <%if objRS1("FeelBad")=1 then response.write "Level 1"%>
									<%if objRS1("FeelBad")=2 then response.write "Level 2"%>
									<%if objRS1("FeelBad")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("ConcentrationPb")=0 then response.write "Level 0"%>
							        <%if objRS1("ConcentrationPb")=1 then response.write "Level 1"%>
									<%if objRS1("ConcentrationPb")=2 then response.write "Level 2"%>
									<%if objRS1("ConcentrationPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("MovingPb")=0 then response.write "Level 0"%>
							        <%if objRS1("MovingPb")=1 then response.write "Level 1"%>
									<%if objRS1("MovingPb")=2 then response.write "Level 2"%>
									<%if objRS1("MovingPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("DeathThoughts")=0 then response.write "Level 0"%>
							        <%if objRS1("DeathThoughts")=1 then response.write "Level 1"%>
									<%if objRS1("DeathThoughts")=2 then response.write "Level 2"%>
									<%if objRS1("DeathThoughts")=3 then response.write "Level 3"%>&nbsp;</td>
							
							<td align="center"><%=objRS1("SCore")%>&nbsp;</td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						%>


					</table>
						
						</td></tr>	
						<tr><td colspan="2" ><i>Score 1-4: Minimal depression; Score 5-9: Mild depression; Score 10-14: Moderate depression; Score 15-19: Moderately severe depression; Score 20-27: Severe depression.</i></td>
						</tr>	
                        <tr><td><br /></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Problem List</font></p></td>
						</tr>    
						<tr><td></td>
						<td>
						    <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						   <tr><td>1. CKD: Stage <%=objRS("CKDStage")%>, Cause <%=objRS("CKDCause")%>, Biopsy <%=objRS("CKDBiopsy")%></td></tr>
						    
						 <%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
			        	objRS1.Open "Select * from CKDPbList Where (CKDID =" &objRS("CKDID")&") order by OrderNum ", oConn, 1, 3
						%>   
						    
						 <%Do While not objRS1.EOF %>   
						    <tr><td><%=objRS1("OrderNum")%>. <%=objRS1("Problem")%></td></tr>
						 <%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						%>   
						    
						    
						    </table>
						</td>
						</tr>
						
						</table>
							
						<hr>
	    <%Else%>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>	<td  colspan="3"><p><font color="red">Visit Date: <%=objRS("VisitDate")%></font></p></td>
						</tr>
						<%If objRS("ClinicType")="Initial" then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3
					%>
						<tr>	<td  colspan="3"><font face="Arial Black">Consult requested 
						<%If not objRS1.EOF then%>
						by Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
							<%If Len(objRS1("Address1"))>0 then%>
								 of <%=objRS1("Address1")&", "&objRS1("City")&" "&objRS1("STATE")%>
								<%Else%>
								of <%=objRS1("City")&" "&objRS1("STATE")%>
								<%End IF%>
						<%end IF%>	
						<%objRS1.Close
							Set objRS1 = Nothing%>
						 for <%=objRS2("PatientAge")%>-year old 
							 <%if objRS2("Gender")="F" then %>
							female
							<% elseif objRS2("Gender")="M" then %>
							  male
							<%End If%>
						 for management of chronic kidney disease and
						<input type=text name="txtInitialReason<%=objRS("CKDID")%>"  maxlength=500 size=80 value="<%=objRS("InitialReason")%>">
						</font></td>
						</tr>
						<%End IF%>
						<%If objRS("ClinicType")="Return" then%>
						<tr><td  colspan="3"><font face="Arial Black">Returns to clinic for follow-up of management of chronic kidney disease and <input type=text name="txtReturnReason<%=objRS("CKDID")%>"  maxlength=500 size=80 value="<%=objRS("ReturnReason")%>" ID="Text1"></font></td>
						</tr>
						<%end If%>
						
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						

						<tr>	<td width="20%" ><p><font face="Arial Black">Interval History</font></p></td>
							<td width="80%"><textarea rows=4 cols=57 name="txtProblemReason<%=objRS("CKDID")%>" ><%=objRS("ProblemReason")%></textarea></td>
						</tr>
						<tr><td></td>
						    <td>Infection since last seen: <Select name="txtInfection<%=objRS("CKDID")%>">
									<Option <% If objRS("Infection")="" Then Response.Write "Selected"%>>
									<Option <% If objRS("Infection")="URI" Then Response.Write "Selected"%>>URI
									<Option <% If objRS("Infection")="UTI" Then Response.Write "Selected"%>>UTI
									<Option <% If objRS("Infection")="access infection" Then Response.Write "Selected"%>>access infection
								    <Option <% If objRS("Infection")="pneumonia" Then Response.Write "Selected"%>>pneumonia
									<Option <% If objRS("Infection")="cellulitis" Then Response.Write "Selected"%>>cellulitis
									<Option <% If objRS("Infection")="diverticulitis" Then Response.Write "Selected"%>>diverticulitis
									</Select></td></tr>
						<tr>
						</table>
					
						
						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td colspan="2" ><p><font face="Arial Black">Review of Systems</font></p></td>
							
						</tr>
						<tr><td width="10%"></td>
							<td width="90%"><b>Patient endorses:</b>
							<br />
							
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td><input type=checkbox name="txtNausea<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Nausea")="Yes" Then Response.Write "CHECKED"%> >Nausea</td>
							    <td><input type=checkbox name="txtAnorexia<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Anorexia")="Yes" Then Response.Write "CHECKED"%> >Anorexia</td>
							    <td><input type=checkbox name="txtVomiting<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Vomiting")="Yes" Then Response.Write "CHECKED"%>>Vomiting</td>
							    </tr>
							<tr><td><input type=checkbox name="txtWeightChange<%=objRS("CKDID")%>"  value="Yes" <% If objRS("WeightChange")="Yes" Then Response.Write "CHECKED"%> >Weight change</td>
							    <td><input type=checkbox name="txtItching<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Itching")="Yes" Then Response.Write "CHECKED"%> >Itching</td>
							    <td><input type=checkbox name="txtFatigue<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Fatigue")="Yes" Then Response.Write "CHECKED"%> >Fatigue</td>
							</tr>
							<tr><td><input type=checkbox name="txtShortBreath<%=objRS("CKDID")%>"  value="Yes" <% If objRS("ShortBreath")="Yes" Then Response.Write "CHECKED"%> >Breath shortness</td>
							    <td><input type=checkbox name="txtChestPain<%=objRS("CKDID")%>"  value="Yes" <% If objRS("ChestPain")="Yes" Then Response.Write "CHECKED"%> >Chest pain with exertion</td>
							    <td><input type=checkbox name="txtLightheadedness<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Lightheadedness")="Yes" Then Response.Write "CHECKED"%> >Lightheadedness</td>
							    </tr>
							<tr><td><input type=checkbox name="txtFevers<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Fevers")="Yes" Then Response.Write "CHECKED"%> >Recent fevers</td>
							    <td><input type=checkbox name="txtSweating<%=objRS("CKDID")%>" value="Yes" <% If objRS("Sweating")="Yes" Then Response.Write "CHECKED"%> >Chills or sweat</td>
							    <td><input type=checkbox name="txtDiarrhea<%=objRS("CKDID")%>"  value="Yes" <% If objRS("Diarrhea")="Yes" Then Response.Write "CHECKED"%>>Diarrhea</td>
							</tr>
							<tr><td><input type=checkbox name="txtNSAID<%=objRS("CKDID")%>"  value="Yes" <% If objRS("NSAID")="Yes" Then Response.Write "CHECKED"%>>NSAID use</td>
							    <td></td>
							    <td></td>
							</tr>
							
							</table>
						</td>
							
						    </tr>    
					   
										
								<tr>	<td ></td>
							        <td>Other: <br /><textarea rows=3 cols=57 name="txtStatement<%=objRS("CKDID")%>" ><%=objRS("Statement")%></textarea></td>
						</tr>		
						<tr><td width="10%"></td>
							<td width="90%"><b>Patient denies: </b><br />
							
							<Table border=0 cellpadding="0" cellspacing="0" width="100%">
							<tr><td><input type=checkbox name="txtDeniesNausea<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesNausea")="Yes" Then Response.Write "CHECKED"%> >Nausea</td>
							    <td><input type=checkbox name="txtDeniesAnorexia<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesAnorexia")="Yes" Then Response.Write "CHECKED"%> >Anorexia</td>
							    <td><input type=checkbox name="txtDeniesVomiting<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesVomiting")="Yes" Then Response.Write "CHECKED"%>>Vomiting</td>
							    </tr>
							<tr><td><input type=checkbox name="txtDeniesWeightChange<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesWeightChange")="Yes" Then Response.Write "CHECKED"%> >Weight change</td>
							    <td><input type=checkbox name="txtDeniesItching<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesItching")="Yes" Then Response.Write "CHECKED"%> >Itching</td>
							    <td><input type=checkbox name="txtDeniesFatigue<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesFatigue")="Yes" Then Response.Write "CHECKED"%> >Fatigue</td>
							</tr>
							<tr><td><input type=checkbox name="txtDeniesShortBreath<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesShortBreath")="Yes" Then Response.Write "CHECKED"%> >Breath shortness</td>
							    <td><input type=checkbox name="txtDeniesChestPain<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesChestPain")="Yes" Then Response.Write "CHECKED"%> >Chest pain with exertion</td>
						    	<td><input type=checkbox name="txtDeniesLightheadedness<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesLightheadedness")="Yes" Then Response.Write "CHECKED"%> >Lightheadedness</td>
							    <tr>
							<tr><td><input type=checkbox name="txtDeniesFevers<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesFevers")="Yes" Then Response.Write "CHECKED"%> >Recent fevers</td>
							    <td><input type=checkbox name="txtDeniesSweating<%=objRS("CKDID")%>" value="Yes" <% If objRS("DeniesSweating")="Yes" Then Response.Write "CHECKED"%> >Chills or sweat</td>
							    <td><input type=checkbox name="txtDeniesDiarrhea<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesDiarrhea")="Yes" Then Response.Write "CHECKED"%>>Diarrhea</td>
							</tr>
							<tr><td><input type=checkbox name="txtDeniesNSAID<%=objRS("CKDID")%>"  value="Yes" <% If objRS("DeniesNSAID")="Yes" Then Response.Write "CHECKED"%>>NSAID use</td>
							    <td></td>
							    <td></td>
							</tr>
							
							</table>
						</td>
						</tr>    
					   	<tr>	<td ></td>
							    <td>Other: <br /><textarea rows=3 cols=57 name="txtDeniesStatement<%=objRS("CKDID")%>" ><%=objRS("DeniesStatement")%></textarea></td>
						</tr>	
						<tr> <td colspan="2" ><input type=checkbox name="txtReviewNegative<%=objRS("CKDID")%>"  value="Yes" <% If objRS("ReviewNegative")="Yes" Then Response.Write "CHECKED"%> >Other than above, remaining review of systems is negative</td>
									
							</tr>
						<tr><td><br /></td></tr>	
						
						 <tr><td colspan="2" ><p><font face="Arial Black">Patient Health Questionnaire (PHQ-9) - Depression score</font></p></td>
							
						</tr>  
						<tr><td colspan="2">
						
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
						<td  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">1.Little interest in things<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">2.Feeling down<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">3.Sleep disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">4.Feeling tired<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">5.Appetite disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">6.Feeling bad<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">7.Trouble concentrating<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">8.Moving or speaking disorder<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">9.Death thoughts<font color="Red">*</font></td>
						<td  bgcolor="#dbdbdb" align="center">Score <i>(All 9 levels to be entered)</i></td>
						</tr>
						
				    	<tr>
						<td width="13%" ><input type=text name="txtPHQDate<%=objRS("CKDID")%>" onBlur="validate_date(this,'PHQ Date')"  size=8 value="<%=Date%>"  maxlength=10></td>
						
						<td ><Select name="txtInterest<%=objRS("CKDID")%>" >
						                <option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtFeelDown<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtSleepPb<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtFeelTired<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtAppetitePb<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtFeelBad<%=objRS("CKDID")%>" >
										<option value="">
										<Option value="0">Level 0
										<Option value="1">Level 1
										<option value="2">Level 2
										<Option value="3">Level 3
									</Select></td>
						<td ><Select name="txtConcentrationPb<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtMovingPb<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
						<td ><Select name="txtDeathThoughts<%=objRS("CKDID")%>" >
										<option value="">
										<Option value=0>Level 0
										<Option value=1>Level 1
										<option value=2>Level 2
										<Option value=3>Level 3
									</Select></td>
					

						<td width="9%" ><input type=submit name=btnSubmit value="Calcul">
							<input type=hidden name=ID value=<%=Request.QueryString("ID")%>>
							
							</td>
					</tr>
			
						<%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
			        	objRS1.Open "Select * from CKDPHQ9 Where (PatientID =" & Request.QueryString("ID")&") and PHQDate <= '"&objRS("VisitDate")&"' ", oConn, 1, 3
						Do While not objRS1.EOF%>
						<TR>

							<td align="center"><%=objRS1("PHQDate")%></td>
							<td align="center">
							        <%if objRS1("Interest")=0 then response.write "Level 0"%>
							        <%if objRS1("Interest")=1 then response.write "Level 1"%>
									<%if objRS1("Interest")=2 then response.write "Level 2"%>
									<%if objRS1("Interest")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelDown")=0 then response.write "Level 0"%>
									<%if objRS1("FeelDown")=1 then response.write "Level 1"%>
									<%if objRS1("FeelDown")=2 then response.write "Level 2"%>
									<%if objRS1("FeelDown")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("SleepPb")=0 then response.write "Level 0"%>
							        <%if objRS1("SleepPb")=1 then response.write "Level 1"%>
									<%if objRS1("SleepPb")=2 then response.write "Level 2"%>
									<%if objRS1("SleepPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelTired")=0 then response.write "Level 0"%>
									<%if objRS1("FeelTired")=1 then response.write "Level 1"%>
									<%if objRS1("FeelTired")=2 then response.write "Level 2"%>
									<%if objRS1("FeelTired")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("AppetitePb")=0 then response.write "Level 0"%>
									<%if objRS1("AppetitePb")=1 then response.write "Level 1"%>
									<%if objRS1("AppetitePb")=2 then response.write "Level 2"%>
									<%if objRS1("AppetitePb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("FeelBad")=0 then response.write "Level 0"%>
							        <%if objRS1("FeelBad")=1 then response.write "Level 1"%>
									<%if objRS1("FeelBad")=2 then response.write "Level 2"%>
									<%if objRS1("FeelBad")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("ConcentrationPb")=0 then response.write "Level 0"%>
							        <%if objRS1("ConcentrationPb")=1 then response.write "Level 1"%>
									<%if objRS1("ConcentrationPb")=2 then response.write "Level 2"%>
									<%if objRS1("ConcentrationPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("MovingPb")=0 then response.write "Level 0"%>
							        <%if objRS1("MovingPb")=1 then response.write "Level 1"%>
									<%if objRS1("MovingPb")=2 then response.write "Level 2"%>
									<%if objRS1("MovingPb")=3 then response.write "Level 3"%>&nbsp;</td>
							<td align="center">
							        <%if objRS1("DeathThoughts")=0 then response.write "Level 0"%>
							        <%if objRS1("DeathThoughts")=1 then response.write "Level 1"%>
									<%if objRS1("DeathThoughts")=2 then response.write "Level 2"%>
									<%if objRS1("DeathThoughts")=3 then response.write "Level 3"%>&nbsp;</td>
							
							<td align="center"><%=objRS1("SCore")%>&nbsp;</td>

						</TR>
							<%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						%>


					</table>
						
						</td></tr>	
						<tr><td colspan="2" ><i>Score 1-4: Minimal depression; Score 5-9: Mild depression; Score 10-14: Moderate depression; Score 15-19: Moderately severe depression; Score 20-27: Severe depression.</i></td>
						</tr>	
                        <tr><td><br /></td></tr>
						<tr><td colspan="2" ><p><font face="Arial Black">Problem List</font></p></td>
						</tr>    
						<tr><td></td>
						<td>
						    <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						    <tr><td>1. CKD: Stage<Select name="txtCKDStage<%=objRS("CKDID")%>" >
										<Option  <%if objRS("CKDStage")="" then response.write "Selected"%>>
										<Option value="1" <%if objRS("CKDStage")="1" then response.write "Selected"%>>1
										<Option value="2" <%if objRS("CKDStage")="2" then response.write "Selected"%>>2
										<Option value="3" <%if objRS("CKDStage")="3" then response.write "Selected"%>>3
										<Option value="4" <%if objRS("CKDStage")="4" then response.write "Selected"%>>4
										<Option value="5" <%if objRS("CKDStage")="5" then response.write "Selected"%>>5
									</Select>
						 Cause<input type=text name="txtCKDCause<%=objRS("CKDID")%>"  maxlength=50 size=15 value="<%=objRS("CKDCause")%>" > Biopsy<input type=text name="txtCKDBiopsy<%=objRS("CKDID")%>"  maxlength=50 size=20 value="<%=objRS("CKDBiopsy")%>" ></td></tr>
						    
						 <%
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
			        	objRS1.Open "Select * from CKDPbList Where (CKDID =" &objRS("CKDID")&") order by OrderNum ", oConn, 1, 3
						%>   
						    
						   			
						    
						 <%Do While not objRS1.EOF %>   
						    <tr><td><Select name="txtOrderNum<%=objRS1("PbID")%>" >
										<Option  <%if objRS1("OrderNum")="" then response.write "Selected"%>>
										<Option value="2" <%if objRS1("OrderNum")="2" then response.write "Selected"%>>2
										<Option value="3" <%if objRS1("OrderNum")="3" then response.write "Selected"%>>3
										<Option value="4" <%if objRS1("OrderNum")="4" then response.write "Selected"%>>4
										<Option value="5" <%if objRS1("OrderNum")="5" then response.write "Selected"%>>5
										<Option value="6" <%if objRS1("OrderNum")="6" then response.write "Selected"%>>6
										<Option value="7" <%if objRS1("OrderNum")="7" then response.write "Selected"%>>7
										<Option value="8" <%if objRS1("OrderNum")="8" then response.write "Selected"%>>8
										<Option value="9" <%if objRS1("OrderNum")="9" then response.write "Selected"%>>9
										<Option value="10" <%if objRS1("OrderNum")="10" then response.write "Selected"%>>10
										<Option value="11" <%if objRS1("OrderNum")="11" then response.write "Selected"%>>11
										<Option value="12" <%if objRS1("OrderNum")="12" then response.write "Selected"%>>12
										<Option value="13" <%if objRS1("OrderNum")="13" then response.write "Selected"%>>13
										<Option value="14" <%if objRS1("OrderNum")="14" then response.write "Selected"%>>14
										<Option value="15" <%if objRS1("OrderNum")="15" then response.write "Selected"%>>15
									</Select><input type=text name="txtProblem<%=objRS1("PbID")%>"  maxlength=500 size=50 value="<%=objRS1("Problem")%>" ></td></tr>
						 <%objRS1.MoveNext
						Loop

						objRS1.Close
						Set objRS1 = Nothing
						%>   
						    
						     <tr><td><Select name="txtNewOrderNum<%=objRS("CKDID")%>" >
										<Option  >
										<Option value="2" >2
										<Option value="3" >3
										<Option value="4" >4
										<Option value="5" >5
										<Option value="6" >6
										<Option value="7" >7
										<Option value="8" >8
										<Option value="9" >9
										<Option value="10" >10
										<Option value="11" >11
										<Option value="12" >12
										<Option value="13" >13
										<Option value="14" >14
										<Option value="15" >15
										
									</Select><input type=text name="txtNewProblem<%=objRS("CKDID")%>"  maxlength=500 size=50  ></td></tr>
							<tr><td><Select name="txtNewOrderNum2<%=objRS("CKDID")%>" >
										<Option  >
										<Option value="2" >2
										<Option value="3" >3
										<Option value="4" >4
										<Option value="5" >5
										<Option value="6" >6
										<Option value="7" >7
										<Option value="8" >8
										<Option value="9" >9
										<Option value="10" >10
										<Option value="11" >11
										<Option value="12" >12
										<Option value="13" >13
										<Option value="14" >14
										<Option value="15" >15
										
									</Select><input type=text name="txtNewProblem2<%=objRS("CKDID")%>"  maxlength=500 size=50  ></td></tr>
							<tr><td><Select name="txtNewOrderNum3<%=objRS("CKDID")%>" >
										<Option  >
										<Option value="2" >2
										<Option value="3" >3
										<Option value="4" >4
										<Option value="5" >5
										<Option value="6" >6
										<Option value="7" >7
										<Option value="8" >8
										<Option value="9" >9
										<Option value="10" >10
										<Option value="11" >11
										<Option value="12" >12
										<Option value="13" >13
										<Option value="14" >14
										<Option value="15" >15
										
									</Select><input type=text name="txtNewProblem3<%=objRS("CKDID")%>"  maxlength=500 size=50  ></td></tr>	
						    </table>
						</td>
						</tr>
						
						</table>
						<hr>
						<input type="submit" name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
		<%End If%>	
						
					<%objRS.MoveNext
							Loop%>
					
					</form>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


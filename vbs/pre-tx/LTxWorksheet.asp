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
					
										
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					
					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PConfID from LTxWorksheet Where (PConfID ='"&Request.QueryString("Conf")&"')", oConn, 1, 3

					If oRS1.EOF Then
					
					    Set oRS = Server.CreateObject("ADODB.Recordset")
					    oRS.Open "Select * FROM  ProposedCommitteeConf INNER JOIN LTxWorksheet ON ProposedCommitteeConf.PConfID = LTxWorksheet.PConfID Where (PatientID ="&Request.QueryString("ID")&") and dbo.LTxWorksheet.LastChange is not null order by CommitteeDate desc", oConn, 1, 3
					
					    If not oRS.EOF Then
					    
					   
					
						adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into LTxWorksheet (PConfID"
						strValues =  "Values ( " &CStr(Request.QueryString("Conf")) & " "

                       
					    If Len(oRS("LabDate"))>0 then
					    strInsert = strInsert & ", LabDate"
					    strValues = strValues &", '" & Cstr(oRS("LabDate"))&"' "
					    End If
					    strInsert = strInsert & ", Alcohol"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Alcohol")))&"' "
					    strInsert = strInsert & ", HepB"
					    strValues = strValues &", '" & Cstr(oRS("HepB"))&"' "
					    strInsert = strInsert & ", HepC"
					    strValues = strValues &", '" & Cstr(oRS("HepC"))&"' "
					    strInsert = strInsert & ", NAFLD"
					    strValues = strValues &", '" & Cstr(oRS("NAFLD"))&"' "
					    strInsert = strInsert & ", Cryptogenic"
					    strValues = strValues &", '" & Cstr(oRS("Cryptogenic"))&"' "
					    strInsert = strInsert & ", ESLD"
					    strValues = strValues &", '" & Cstr(oRS("ESLD"))&"' "
					    strInsert = strInsert & ", HCC"
					    strValues = strValues &", '" & Cstr(oRS("HCC"))&"' "
					    strInsert = strInsert & ", OtherEtiology"
					    strValues = strValues &", '" & Cstr(oRS("OtherEtiology"))&"' "
					    strInsert = strInsert & ", OtherIndication"
					    strValues = strValues &", '" & Cstr(oRS("OtherIndication"))&"' "
					    strInsert = strInsert & ", Ascites"
					    strValues = strValues &", '" & Cstr(oRS("Ascites"))&"' "
					    strInsert = strInsert & ", Edema"
					    strValues = strValues &", '" & Cstr(oRS("Edema"))&"' "
					    strInsert = strInsert & ", Encephalopathy"
					    strValues = strValues &", '" & Cstr(oRS("Encephalopathy"))&"' "
					    strInsert = strInsert & ", VaricealBleeding"
					    strValues = strValues &", '" & Cstr(oRS("VaricealBleeding"))&"' "
					    strInsert = strInsert & ", PMHX"
					    strValues = strValues &", '" & Cstr(newstr(oRS("PMHX")))&"' "
					    strInsert = strInsert & ", PSHX"
					    strValues = strValues &", '" & Cstr(newstr(oRS("PSHX")))&"' "
					    strInsert = strInsert & ", Creat"
					    strValues = strValues &", '" & Cstr(oRS("Creat"))&"' "
					    strInsert = strInsert & ", Tbili"
					    strValues = strValues &", '" & Cstr(oRS("Tbili"))&"' "
					    strInsert = strInsert & ", Albumin"
					    strValues = strValues &", '" & Cstr(oRS("Albumin"))&"' "
					    strInsert = strInsert & ", INR"
					    strValues = strValues &", '" & Cstr(oRS("INR"))&"' "
					    strInsert = strInsert & ", [24CreatClear]"
					    strValues = strValues &", '" & Cstr(oRS("24CreatClear"))&"' "
					    strInsert = strInsert & ", [24UrProtein]"
					    strValues = strValues &", '" & Cstr(oRS("24UrProtein"))&"' "
					    strInsert = strInsert & ", MELD"
					    strValues = strValues &", '" & Cstr(oRS("MELD"))&"' "
					    strInsert = strInsert & ", CTP"
					    strValues = strValues &", '" & Cstr(oRS("CTP"))&"' "
					    strInsert = strInsert & ", HBsAg"
					    strValues = strValues &", '" & Cstr(oRS("HBsAg"))&"' "
					    strInsert = strInsert & ", HBsAb"
					    strValues = strValues &", '" & Cstr(oRS("HBsAb"))&"' "
					    strInsert = strInsert & ", HBcAb"
					    strValues = strValues &", '" & Cstr(oRS("HBcAb"))&"' "
					    strInsert = strInsert & ", HCV"
					    strValues = strValues &", '" & Cstr(oRS("HCV"))&"' "
					    If Len(oRS("HCAb"))>0 then
					    strInsert = strInsert & ", HCAb"
					    strValues = strValues &", '" & Cstr(oRS("HCAb"))&"' "
					    End IF
					    strInsert = strInsert & ", CMV"
					    strValues = strValues &", '" & Cstr(oRS("CMV"))&"' "
					    strInsert = strInsert & ", EBV"
					    strValues = strValues &", '" & Cstr(oRS("EBV"))&"' "
					    strInsert = strInsert & ", Quantiferon"
					    strValues = strValues &", '" & Cstr(oRS("Quantiferon"))&"' "
					    strInsert = strInsert & ", ABG"
					    strValues = strValues &", '" & Cstr(newstr(oRS("ABG")))&"' "
					    strInsert = strInsert & ", PFT"
					    strValues = strValues &", '" & Cstr(newstr(oRS("PFT")))&"' "
					    strInsert = strInsert & ", LVEF"
					    strValues = strValues &", '" & Cstr(newstr(oRS("LVEF")))&"' "
					    strInsert = strInsert & ", PASP"
					    strValues = strValues &", '" & Cstr(newstr(oRS("PASP")))&"' "
					    strInsert = strInsert & ", ValvularLesions"
					    strValues = strValues &", '" & Cstr(newstr(oRS("ValvularLesions")))&"' "
					    strInsert = strInsert & ", Shunts"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Shunts")))&"' "
					    strInsert = strInsert & ", EchOTHER"
					    strValues = strValues &", '" & Cstr(newstr(oRS("EchOTHER")))&"' "
					    strInsert = strInsert & ", EKG"
					    strValues = strValues &", '" & Cstr(newstr(oRS("EKG")))&"' "
					    strInsert = strInsert & ", StressTest"
					    strValues = strValues &", '" & Cstr(newstr(oRS("StressTest")))&"' "
					    strInsert = strInsert & ", StressTestInterpretation"
					    strValues = strValues &", '" & Cstr(newstr(oRS("StressTestInterpretation")))&"' "
					    strInsert = strInsert & ", HCCTestInterpretation"
					    strValues = strValues &", '" & Cstr(newstr(oRS("HCCTestInterpretation")))&"' "
					    strInsert = strInsert & ", HCCTest"
					    strValues = strValues &", '" & Cstr(newstr(oRS("HCCTest")))&"' "
					    strInsert = strInsert & ", Thrombus"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Thrombus")))&"' "
					    strInsert = strInsert & ", OtherThrombus"
					    strValues = strValues &", '" & Cstr(newstr(oRS("OtherThrombus")))&"' "
					    strInsert = strInsert & ", Dental"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Dental")))&"' "
					    strInsert = strInsert & ", Dexa"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Dexa")))&"' "
					    strInsert = strInsert & ", EsoVarices"
					    strValues = strValues &", '" & Cstr(newstr(oRS("EsoVarices")))&"' "
					    strInsert = strInsert & ", GastricVarices"
					    strValues = strValues &", '" & Cstr(newstr(oRS("GastricVarices")))&"' "
					    strInsert = strInsert & ", OtherEGD"
					    strValues = strValues &", '" & Cstr(newstr(oRS("OtherEGD")))&"' "
					    strInsert = strInsert & ", Polyps"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Polyps")))&"' "
					    strInsert = strInsert & ", OtherColonoscopy"
					    strValues = strValues &", '" & Cstr(newstr(oRS("OtherColonoscopy")))&"' "
					    strInsert = strInsert & ", PAP"
					    strValues = strValues &", '" & Cstr(newstr(oRS("PAP")))&"' "
					    strInsert = strInsert & ", MAMMO"
					    strValues = strValues &", '" & Cstr(newstr(oRS("MAMMO")))&"' "
					    strInsert = strInsert & ", TransvagUS"
					    strValues = strValues &", '" & Cstr(newstr(oRS("TransvagUS")))&"' "
					    strInsert = strInsert & ", Vaccinations"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Vaccinations")))&"' "
					    strInsert = strInsert & ", Comments"
					    strValues = strValues &", '" & Cstr(newstr(oRS("Comments")))&"' "


						'Create the command object
					    Set objCmd = Server.CreateObject("ADODB.Command")

					    'Set the command object properties
					    Set objCmd.ActiveConnection = oConn
					    objCmd.CommandText = strInsert &") "& strValues &")"
					    objCmd.CommandType = adCmdText

					    'Execute the command
					    objCmd.Execute

					
					    'Close and dereference database objects
					    Set objCmd = Nothing
						
						Else
						
						    
						
						 adCmdText = 1
						'Start building the SQL string
						strInsert = "Insert into LTxWorksheet (PConfID) Values ( " &CStr(Request.QueryString("Conf")) & ")"

						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing
						
						
						
						     Set oRS2 = Server.CreateObject("ADODB.Recordset")
					         oRS2.Open "Select * FROM IDClinical Where (PatientID ="&Request.QueryString("ID")&") ", oConn, 1, 3
					
					         If not oRS2.EOF Then
					         
					            'Start building the SQL string to update insurance table
					                    strSQL = "UPDATE LTxWorksheet SET "

					                    'Add the value to the SQL string
					                    strSQL = strSQL & " HBsAg = '"& Cstr(oRS2("HBsAg")) & "'"
					                    strSQL = strSQL & ", HBsAb = '"& Cstr(oRS2("HBsAb")) & "'"
					                    strSQL = strSQL & ", HBcAb = '"& Cstr(oRS2("HBcAb")) & "'"
					                    strSQL = strSQL & ", HCAb = '"& Cstr(oRS2("HCAb")) & "'"
					                    strSQL = strSQL & ", CMV = '"& Cstr(oRS2("CMVAb")) & "'"
					                    strSQL = strSQL & ", EBV = '"& Cstr(oRS2("EBVIgG")) & "'"
					                    strSQL = strSQL & ", Quantiferon = '"& Cstr(oRS2("Quantiferon")) & "'"
					                    
					                'Set the Where clause
					                strSQL = strSQL & " Where (PConfID =" &Request.QueryString("Conf")&") "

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
                			
					         
					         End if
						
						    oRS2.Close
					         Set oRS2 = Nothing
						
						End If
		
						oRS.Close
					    Set oRS = Nothing 
					
					
						End If
					oRS1.Close
					Set oRS1 = Nothing 
					
					
					
					
					
			If Request.Form("Action") = "Update" Then
			
			       			
			        'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LTxWorksheet SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "& Cstr(Date) &"' "
					strSQL = strSQL & ", Alcohol = '"& Cstr(Request.Form("txtAlcohol")) & "'"
					strSQL = strSQL & ", HepB = '"& Cstr(Request.Form("txtHepB")) & "'"
					strSQL = strSQL & ", HepC = '"& Cstr(Request.Form("txtHepC")) & "'"
					strSQL = strSQL & ", NAFLD = '"& Cstr(Request.Form("txtNAFLD")) & "'"
					strSQL = strSQL & ", Cryptogenic = '"& Cstr(Request.Form("txtCryptogenic")) & "'"
					strSQL = strSQL & ", OtherEtiology = '"& Cstr(newstr(Request.Form("txtOtherEtiology"))) & "'"
					strSQL = strSQL & ", ESLD = '"& Cstr(Request.Form("txtESLD")) & "'"
					strSQL = strSQL & ", HCC = '"& Cstr(Request.Form("txtHCC")) & "'"
					strSQL = strSQL & ", OtherIndication = '"& Cstr(newstr(Request.Form("txtOtherIndication"))) & "'"
					strSQL = strSQL & ", Ascites = '"& Cstr(newstr(Request.Form("txtAscites"))) & "'"
					strSQL = strSQL & ", Edema = '"& Cstr(newstr(Request.Form("txtEdema"))) & "'"
					strSQL = strSQL & ", Encephalopathy = '"& Cstr(newstr(Request.Form("txtEncephalopathy"))) & "'"
					strSQL = strSQL & ", VaricealBleeding = '"& Cstr(newstr(Request.Form("txtVaricealBleeding"))) & "'"
					strSQL = strSQL & ", PMHX = '"& Cstr(newstr(Request.Form("txtPMHX"))) & "'"
					strSQL = strSQL & ", PSHX = '"& Cstr(newstr(Request.Form("txtPSHX"))) & "'"
					If Len(Request.Form("txtLabDate"))=0 Then
							strSQL = strSQL & ", LabDate = Null"
						Else
							strSQL = strSQL & ", LabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
						End If
					
					strSQL = strSQL & ", Creat = '"& Cstr(newstr(Request.Form("txtCreat"))) & "'"
					strSQL = strSQL & ", Tbili = '"& Cstr(newstr(Request.Form("txtTbili"))) & "'"
					strSQL = strSQL & ", Albumin = '"& Cstr(newstr(Request.Form("txtAlbumin"))) & "'"
					strSQL = strSQL & ", INR = '"& Cstr(newstr(Request.Form("txtINR"))) & "'"
					strSQL = strSQL & ", [24CreatClear] = '"& Cstr(newstr(Request.Form("txt24CreatClear"))) & "'"
					strSQL = strSQL & ", [24UrProtein] = '"& Cstr(newstr(Request.Form("txt24UrProtein"))) & "'"
					strSQL = strSQL & ", MELD = '"& Cstr(newstr(Request.Form("txtMELD"))) & "'"
					strSQL = strSQL & ", CTP = '"& Cstr(newstr(Request.Form("txtCTP"))) & "'"
					strSQL = strSQL & ", HBsAg = '"& Cstr(newstr(Request.Form("txtHBsAg"))) & "'"
					strSQL = strSQL & ", HBsAb = '"& Cstr(newstr(Request.Form("txtHBsAb"))) & "'"
					strSQL = strSQL & ", HBcAb = '"& Cstr(newstr(Request.Form("txtHBcAb"))) & "'"
					strSQL = strSQL & ", HCV = '"& Cstr(newstr(Request.Form("txtHCV"))) & "'"
					strSQL = strSQL & ", HCAb = '"& Cstr(newstr(Request.Form("txtHCAb"))) & "'"
					strSQL = strSQL & ", CMV = '"& Cstr(newstr(Request.Form("txtCMV"))) & "'"
					strSQL = strSQL & ", EBV = '"& Cstr(newstr(Request.Form("txtEBV"))) & "'"
					strSQL = strSQL & ", Quantiferon = '"& Cstr(newstr(Request.Form("txtQuantiferon"))) & "'"
					strSQL = strSQL & ", ABG = '"& Cstr(newstr(Request.Form("txtABG"))) & "'"
					strSQL = strSQL & ", PFT = '"& Cstr(newstr(Request.Form("txtPFT"))) & "'"
					strSQL = strSQL & ", LVEF = '"& Cstr(newstr(Request.Form("txtLVEF"))) & "'"
					strSQL = strSQL & ", PASP = '"& Cstr(newstr(Request.Form("txtPASP"))) & "'"
					strSQL = strSQL & ", ValvularLesions = '"& Cstr(newstr(Request.Form("txtValvularLesions"))) & "'"
					strSQL = strSQL & ", Shunts = '"& Cstr(newstr(Request.Form("txtShunts"))) & "'"
					strSQL = strSQL & ", EchOTHER = '"& Cstr(newstr(Request.Form("txtEchOTHER"))) & "'"
					strSQL = strSQL & ", EKG = '"& Cstr(newstr(Request.Form("txtEKG"))) & "'"
					strSQL = strSQL & ", StressTest = '"& Cstr(newstr(Request.Form("txtStressTest"))) & "'"
					strSQL = strSQL & ", StressTestInterpretation = '"& Cstr(newstr(Request.Form("txtStressTestInterpretation"))) & "'"
					strSQL = strSQL & ", HCCTestInterpretation = '"& Cstr(newstr(Request.Form("txtHCCTestInterpretation"))) & "'"
					strSQL = strSQL & ", HCCTest = '"& Cstr(newstr(Request.Form("txtHCCTest"))) & "'"
					strSQL = strSQL & ", Thrombus = '"& Cstr(newstr(Request.Form("txtThrombus"))) & "'"
					strSQL = strSQL & ", OtherThrombus = '"& Cstr(newstr(Request.Form("txtOtherThrombus"))) & "'"
					strSQL = strSQL & ", Dental = '"& Cstr(newstr(Request.Form("txtDental"))) & "'"
					strSQL = strSQL & ", Dexa = '"& Cstr(newstr(Request.Form("txtDexa"))) & "'"
					strSQL = strSQL & ", EsoVarices = '"& Cstr(newstr(Request.Form("txtEsoVarices"))) & "'"
					strSQL = strSQL & ", GastricVarices = '"& Cstr(newstr(Request.Form("txtGastricVarices"))) & "'"
					strSQL = strSQL & ", OtherEGD = '"& Cstr(newstr(Request.Form("txtOtherEGD"))) & "'"
					strSQL = strSQL & ", Polyps = '"& Cstr(newstr(Request.Form("txtPolyps"))) & "'"
					strSQL = strSQL & ", OtherColonoscopy = '"& Cstr(newstr(Request.Form("txtOtherColonoscopy"))) & "'"
					strSQL = strSQL & ", PAP = '"& Cstr(newstr(Request.Form("txtPAP"))) & "'"
					strSQL = strSQL & ", MAMMO = '"& Cstr(newstr(Request.Form("txtMAMMO"))) & "'"
					strSQL = strSQL & ", TransvagUS = '"& Cstr(newstr(Request.Form("txtTransvagUS"))) & "'"
					strSQL = strSQL & ", Vaccinations = '"& Cstr(newstr(Request.Form("txtVaccinations"))) & "'"
					strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (PConfID =" & Request.QueryString("Conf")&") "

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
	

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLWorksheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "ConfID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					
					objParm.Value = Request.QueryString("Conf")
					
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from qPhysicians Where PatientID =" &Request.QueryString ("ID")&" and  Referring = '1' "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3
					 Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					  objRS3.Open "Select TalkToWhom from PreTxClinical where PatientID =" &Request.QueryString ("ID")&" order by TalkDate desc ", oConn, 1, 3

					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Liver Transplant Worksheet</font></td>
						<td align="right"></td>
					</tr>
					</table>
					
						<hr color="#191995">
					<form action=LTxWorksheet.asp?ID=<%=Request.QueryString ("ID")%>&Conf=<%=Request.QueryString ("Conf")%> method=post name=frmDisplay>
					<input type=hidden name=Action value=Update>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>NAME:</b> <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></font> </td>
							<td><b>U#:</b> <%=objRS("HospitalNum")%></td>
							<td><b>DOB:</b> <%=objRS("DOB")%></td>
							<td><b>AGE:</b> <%=objRS("RecipientAge")%></td>
						</tr>
						
						<tr><td colspan="3"><b>ADDRESS: </b><%=objRS("Address")&", "&objRS("City")&", "&objRS("State")&", "&objRS("Zip")%></td>
						<td><b>Gender:</b> <%=objRS("Gender")%></td></tr>
						
						<tr><td colspan="4"><b>REFERRING MD: </b><%If not objRS1.EOF then Response.write objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Address1")&", "&objRS1("Address2")&", "&objRS1("City")&", "&objRS1("State")%></td></tr>
						<tr><td colspan="4"><b>HEP. ADVOCATE: </b><%=objRS("HepAdvocate") %></td></tr>
						<tr><td colspan="4"><b>SURGEON: </b><%If Len(objRS3("TalkToWhom"))>0 then response.write Right(objRS3("TalkToWhom"),Len(objRS3("TalkToWhom"))-InStr(objRS3("TalkToWhom")," "))%> &nbsp; </td></tr>
						
						<tr>
							<td><b>ABO:</b> <%=objRS("ABO")%></font> </td>
							<td><b>HEIGHT:</b> <%=objRS("cmHeight")%>cm.</td>
							<td><b>WEIGHT: </b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg.</td>
							<td><b>BMI:</b> <% If Len(objRS("BMI"))>0 then response.write Round(objRS("BMI"))%></td>
						</tr>
						</table>
						<hr />
                    
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>Etiology: </b></td>
							<td><input type=checkbox value="Yes" <% If objRS("Alcohol")="Yes" Then Response.Write "CHECKED"%>  name="txtAlcohol" >Alcohol</td>
							<td><input type=checkbox value="Yes" <% If objRS("HepB")="Yes" Then Response.Write "CHECKED"%> name="txtHepB" >Hepatitis B</td>
							<td><input type=checkbox value="Yes" <% If objRS("HepC")="Yes"   Then Response.Write "CHECKED"%>  name="txtHepC" >Hepatitis C</td>
							<td><input type=checkbox value="Yes" <% If objRS("NAFLD")="Yes" Then Response.Write "CHECKED"%> name="txtNAFLD" >NAFLD</td>
							<td><input type=checkbox value="Yes" <% If objRS("Cryptogenic")="Yes" Then Response.Write "CHECKED"%> name="txtCryptogenic" >Cryptogenic</td>
							<td >Other: <input type=text name="txtOtherEtiology" maxlength=500 size=15 value="<%=objRS("OtherEtiology")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></u></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr><td><b>Indication for OLT: </b></td>
							<td><input type=checkbox value="Yes" <% If objRS("ESLD")="Yes" Then Response.Write "CHECKED"%> name="txtESLD" >ESLD</td>
							<td><input type=checkbox value="Yes" <% If objRS("HCC")="Yes" Then Response.Write "CHECKED"%> name="txtHCC" >HCC</td>
							<td colspan="4">Other: <input type=text name="txtOtherIndication" maxlength=500 size=60 value="<%=objRS("OtherIndication")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="7"><b>Ascites: </b><input type=text name="txtAscites" maxlength=50 size=7 value="<%=objRS("Ascites")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Edema: </b><input type=text name="txtEdema" maxlength=50 size=7 value="<%=objRS("Edema")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Encephalopathy: </b><input type=text name="txtEncephalopathy" maxlength=50 size=7 value="<%=objRS("Encephalopathy")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Variceal bleeding: </b><input type=text name="txtVaricealBleeding" maxlength=50 size=7 value="<%=objRS("VaricealBleeding")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td><b>PMHX: </b></td>
							<td colspan="6"><input type=text name="txtPMHX" maxlength=500 size=100 value="<%=objRS("PMHX")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td><b>PSHX: </b></td>
							<td colspan="6"><input type=text name="txtPSHX" maxlength=500 size=100 value="<%=objRS("PSHX")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
					</table>
					
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><b>Lab Date: </b><input type=text onBlur="validate_date(this,'Lab Date')" name="txtLabDate" maxlength=10 size=8 value="<%=objRS("LabDate")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>Creat: </b><input type=text name="txtCreat" maxlength=10 size=4 value="<%=objRS("Creat")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>T.bili: </b><input type=text name="txtTbili" maxlength=10 size=4 value="<%=objRS("Tbili")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>Albumin: </b><input type=text name="txtAlbumin" maxlength=10 size=4 value="<%=objRS("Albumin")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>INR: </b><input type=text name="txtINR" maxlength=10 size=4 value="<%=objRS("INR")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>MELD: </b><input type=text name="txtMELD" maxlength=10 size=4 value="<%=objRS("MELD")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td ><b>24hr Cr. Clear: </b><input type=text name="txt24CreatClear" maxlength=10 size=3 value="<%=objRS("24CreatClear")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td ><b>24hr Ur. Protein: </b><input type=text name="txt24UrProtein" maxlength=10 size=3 value="<%=objRS("24UrProtein")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>CTP: </b><input type=text name="txtCTP" maxlength=10 size=3 value="<%=objRS("CTP")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						    <td><b>EBV: </b><input type=text name="txtEBV" maxlength=10 size=3 value="<%=objRS("EBV")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td colspan="2"><b>Quantiferon: </b><input type=text name="txtQuantiferon" maxlength=10 size=3 value="<%=objRS("Quantiferon")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td><b>HBsAg: </b><input type=text name="txtHBsAg" maxlength=10 size=5 value="<%=objRS("HBsAg")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>HBsAb: </b><input type=text name="txtHBsAb" maxlength=10 size=5 value="<%=objRS("HBsAb")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>HBcAb: </b><input type=text name="txtHBcAb" maxlength=10 size=5 value="<%=objRS("HBcAb")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td colspan="2"><b>HCV gen: </b><input type=text name="txtHCV" maxlength=10 size=4 value="<%=objRS("HCV")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>HCAb: </b><input type=text name="txtHCAb" maxlength=10 size=5 value="<%=objRS("HCAb")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
							<td><b>CMV: </b><input type=text name="txtCMV" maxlength=10 size=5 value="<%=objRS("CMV")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td colspan="6"><b>ABG: </b><input type=text name="txtABG" maxlength=50 size=52 value="<%=objRS("ABG")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>PFT: </b><input type=text name="txtPFT" maxlength=50 size=40 value="<%=objRS("PFT")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td colspan="6"><b>ECHO: LV EF: </b><input type=text name="txtLVEF" maxlength=10 size=5 value="<%=objRS("LVEF")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>%PASP: </b><input type=text name="txtPASP" maxlength=10 size=5 value="<%=objRS("PASP")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>mmHg Valvular lesions: </b><input type=text name="txtValvularLesions" maxlength=10 size=20 value="<%=objRS("ValvularLesions")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Shunts: </b><input type=text name="txtShunts" maxlength=10 size=5 value="<%=objRS("Shunts")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							</td>
							</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>Other: </b><input type=text name="txtEchOTHER" maxlength=100 size=95 value="<%=objRS("EchOTHER")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>EKG: </b><input type=text name="txtEKG" maxlength=500 size=100 value="<%=objRS("EKG")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>STRESS: Type of test: </b><input type=text name="txtStressTest" maxlength=100 size=20 value="<%=objRS("StressTest")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Interpretation: </b><input type=text name="txtStressTestInterpretation" maxlength=1000 size=40 value="<%=objRS("StressTestInterpretation")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>CT/MRI: HCC </b><input type=text name="txtHCCTest" maxlength=500 size=95 value="<%=objRS("HCCTest")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><input type=text name="txtHCCTestInterpretation" maxlength=1000 size=105 value="<%=objRS("HCCTestInterpretation")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>Any thrombus: </b><input type=text name="txtThrombus" maxlength=500 size=30 value="<%=objRS("Thrombus")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Other: </b><input type=text name="txtOtherThrombus" maxlength=500 size=50 value="<%=objRS("OtherThrombus")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>DENTAL: </b><input type=text name="txtDental" maxlength=500 size=30 value="<%=objRS("Dental")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>DEXA: </b><input type=text name="txtDexa" maxlength=500 size=45 value="<%=objRS("Dexa")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>EGD: Eso Varices: </b><input type=text name="txtEsoVarices" maxlength=100 size=15 value="<%=objRS("EsoVarices")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Gastric Varices: </b><input type=text name="txtGastricVarices" maxlength=100 size=15 value="<%=objRS("GastricVarices")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
						    <b>Other: </b><input type=text name="txtOtherEGD" maxlength=500 size=20 value="<%=objRS("OtherEGD")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>COLONOSCOPY: Polyps: </b><input type=text name="txtPolyps" maxlength=100 size=20 value="<%=objRS("Polyps")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>Other: </b><input type=text name="txtOtherColonoscopy" maxlength=500 size=45 value="<%=objRS("OtherColonoscopy")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>PAP: </b><input type=text name="txtPAP" maxlength=100 size=20 value="<%=objRS("PAP")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
							<b>MAMMO: </b><input type=text name="txtMAMMO" maxlength=100 size=20 value="<%=objRS("MAMMO")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;">
						    <b>Transvag. US: </b><input type=text name="txtTransvagUS" maxlength=100 size=20 value="<%=objRS("TransvagUS")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>Vaccinations: </b><input type=text name="txtVaccinations" maxlength=500 size=95 value="<%=objRS("Vaccinations")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
						<tr><td><br /></td></tr>
						
						<tr>
							<td colspan="6"><b>Comments: </b><input type=text name="txtComments" maxlength=500 size=95 value="<%=objRS("Comments")%>" style="border-style: solid; border-width: 0px 0px 1px 0px;"></td>
						</tr>
					</table>
					<hr>
					
					
                    <table border=0 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td>                
                         <%If FullAccess then%>
								<br /><input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
				         <%End If%>
				    </td>  
                    <td align="right">Last Updated: <%=objRS("LastChange")%></td>
                    
                    </form>
                    </tr>
                    </table>
                    <form target="report" action="LTxWorksheetPreview.asp?ID=<%=Request.QueryString ("ID")%>&Conf=<%=Request.QueryString ("Conf")%>" method=post name=frmDisplay>
								<input type=submit name=btnSubmit value="Print Preview"></form>
				<%	'Close and dereference database objects
                    UserRS.Close
					Set UserRS=Nothing
					UserRS1.Close
					Set UserRS1=Nothing
					
					objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					objRS2.Close
		            Set objRS2 = Nothing
		            Set objParm2 = Nothing
		            Set objCmd2 = Nothing
		
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>


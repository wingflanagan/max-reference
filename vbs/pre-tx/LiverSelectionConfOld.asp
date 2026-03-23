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
		<table border="0" cellpadding="0" cellspacing="0">



	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
		}
		}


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
					Dim objRSMD
					Dim objRSSW
					Dim objRSDiet
					Dim objRSTx
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim strSQL4
					Dim myMail
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim objRSOtherTx
					Dim adCmdText
					Dim blnCriticalError
					Dim objRSEmploy
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput,rs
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
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>



				<%

				If Request.Form("Action") = "Update" Then
				
				Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qCommittee"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDConf"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Conf")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					'Set required variables
					adCmdText = 1


                    'Add a communication from the nurse writing the comments on the page
					If Len(Request.Form("txtCommComments"))>0 then

					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from Employees where EmployeeLogin ='" &Session("user_id")& "' ", Oconn, 1, 3

					if not 	objRS3.EOF then

					'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()& "' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(objRS3("EmployeeID")) & "' "

					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "

					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From SC on "&objRS("Committee")&": "& Cstr(newstr(Request.Form("txtCommComments"))) & "' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

					End If


					objRS3.Close
					Set objRS3 = Nothing

					End if
					
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					
					'Update or add CommitteeConfPendings

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3

					if objRS1.EOF then

					'Start building the SQL string
						strInsert = "Insert into max_adm.CommitteeConfPendings (ConfID) Values (" &CStr(Request.QueryString("Conf"))&" )"

						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strInsert
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute
						'Close and dereference database objects
						Set objCmd4 = Nothing
					End IF

					objRS1.Close
					Set objRS1 = Nothing

					'Update record in CommitteeConfPendings

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE max_adm.CommitteeConfPendings SET "

						'Add the value to the SQL string
						strSQL = strSQL & "ConfID = " & Request.QueryString("Conf")

						If Request.Form("txtLVOPP") = 1 Then strSQL = strSQL & ", LVOPP = 1 " Else strSQL = strSQL & ", LVOPP = 0 "
						If Request.Form("txtInfluenza") = 1 Then strSQL = strSQL & ", Influenza = 1 " Else strSQL = strSQL & ", Influenza = 0 "
						If Request.Form("txtABO") = 1 Then strSQL = strSQL & ", ABO = 1 " Else strSQL = strSQL & ", ABO = 0 "
						If Request.Form("txtABDCT") = 1 Then strSQL = strSQL & ", ABDCT = 1 " Else strSQL = strSQL & ", ABDCT = 0 "
						If Request.Form("txtABDMRI") = 1 Then strSQL = strSQL & ", ABDMRI = 1 " Else strSQL = strSQL & ", ABDMRI = 0 "
						If Request.Form("txtPFT") = 1 Then strSQL = strSQL & ", PFT = 1 " Else strSQL = strSQL & ", PFT = 0 "
						If Request.Form("txtBoneScan") = 1 Then strSQL = strSQL & ", BoneScan = 1 " Else strSQL = strSQL & ", BoneScan = 0 "
						If Request.Form("txtHeadCT") = 1 Then strSQL = strSQL & ", HeadCT = 1 " Else strSQL = strSQL & ", HeadCT = 0 "
						If Request.Form("txtHeadMRI") = 1 Then strSQL = strSQL & ", HeadMRI = 1 " Else strSQL = strSQL & ", HeadMRI = 0 "
						If Request.Form("txtAnesthesia") = 1 Then strSQL = strSQL & ", Anesthesia = 1 " Else strSQL = strSQL & ", Anesthesia = 0 "
						If Request.Form("txtCarotidDop") = 1 Then strSQL = strSQL & ", CarotidDop = 1 " Else strSQL = strSQL & ", CarotidDop = 0 "
						If Request.Form("txtChestCT") = 1 Then strSQL = strSQL & ", ChestCT = 1 " Else strSQL = strSQL & ", ChestCT = 0 "
						If Request.Form("txtChestXRay") = 1 Then strSQL = strSQL & ", ChestXRay = 1 " Else strSQL = strSQL & ", ChestXRay = 0 "
						If Request.Form("txtVagUS") = 1 Then strSQL = strSQL & ", VagUS = 1 " Else strSQL = strSQL & ", VagUS = 0 "
						If Request.Form("txtZoster") = 1 Then strSQL = strSQL & ", Zoster = 1 " Else strSQL = strSQL & ", Zoster = 0 "
						If Request.Form("txtVZV") = 1 Then strSQL = strSQL & ", VZV = 1 " Else strSQL = strSQL & ", VZV = 0 "
						If Request.Form("txtQuantiferon") = 1 Then strSQL = strSQL & ", Quantiferon = 1 " Else strSQL = strSQL & ", Quantiferon = 0 "
						If Request.Form("txtPPD") = 1 Then strSQL = strSQL & ", PPD = 1 " Else strSQL = strSQL & ", PPD = 0 "
						If Request.Form("txtStressTest") = 1 Then strSQL = strSQL & ", StressTest = 1 " Else strSQL = strSQL & ", StressTest = 0 "
						If Request.Form("txtCoronaryAngio") = 1 Then strSQL = strSQL & ", CoronaryAngio = 1 " Else strSQL = strSQL & ", CoronaryAngio = 0 "
						If Request.Form("txtPulmonary") = 1 Then strSQL = strSQL & ", Pulmonary = 1 " Else strSQL = strSQL & ", Pulmonary = 0 "
						If Request.Form("txtVascular") = 1 Then strSQL = strSQL & ", Vascular = 1 " Else strSQL = strSQL & ", Vascular = 0 "
						If Request.Form("txtABG") = 1 Then strSQL = strSQL & ", ABG = 1 " Else strSQL = strSQL & ", ABG = 0 "
						If Request.Form("txtDDC") = 1 Then strSQL = strSQL & ", DDC = 1 " Else strSQL = strSQL & ", DDC = 0 "
						If Request.Form("txtDTAP") = 1 Then strSQL = strSQL & ", DTAP = 1 " Else strSQL = strSQL & ", DTAP = 0 "
						If Request.Form("txtFinClear") = 1 Then strSQL = strSQL & ", FinClear = 1 " Else strSQL = strSQL & ", FinClear = 0 "
						If Request.Form("txtEKG") = 1 Then strSQL = strSQL & ", EKG = 1 " Else strSQL = strSQL & ", EKG = 0 "
						If Request.Form("txtECHO") = 1 Then strSQL = strSQL & ", ECHO = 1 " Else strSQL = strSQL & ", ECHO = 0 "
						If Request.Form("txtTXEdClass") = 1 Then strSQL = strSQL & ", TXEdClass = 1 " Else strSQL = strSQL & ", TXEdClass = 0 "
						If Request.Form("txtSW") = 1 Then strSQL = strSQL & ", SW = 1 " Else strSQL = strSQL & ", SW = 0 "
						If Request.Form("txtMedCompliance") = 1 Then strSQL = strSQL & ", MedCompliance = 1 " Else strSQL = strSQL & ", MedCompliance = 0 "
						If Request.Form("txtSCA") = 1 Then strSQL = strSQL & ", SCA = 1 " Else strSQL = strSQL & ", SCA = 0 "
						If Request.Form("txtIDConsult") = 1 Then strSQL = strSQL & ", IDConsult = 1 " Else strSQL = strSQL & ", IDConsult = 0 "
						If Request.Form("txtCardiacConsult") = 1 Then strSQL = strSQL & ", CardiacConsult = 1 " Else strSQL = strSQL & ", CardiacConsult = 0 "
						If Request.Form("txtNutrition") = 1 Then strSQL = strSQL & ", Nutrition = 1 " Else strSQL = strSQL & ", Nutrition = 0 "
						If Request.Form("txtSurgEval") = 1 Then strSQL = strSQL & ", SurgEval = 1 " Else strSQL = strSQL & ", SurgEval = 0 "
						If Request.Form("txtPreOLT") = 1 Then strSQL = strSQL & ", PreOLT = 1 " Else strSQL = strSQL & ", PreOLT = 0 "
						If Request.Form("txtPreLTx") = 1 Then strSQL = strSQL & ", PreLTx = 1 " Else strSQL = strSQL & ", PreLTx = 0 "
						If Request.Form("txtUSTIPS") = 1 Then strSQL = strSQL & ", USTIPS = 1 " Else strSQL = strSQL & ", USTIPS = 0 "
						If Request.Form("txtTwinrix") = 1 Then strSQL = strSQL & ", Twinrix = 1 " Else strSQL = strSQL & ", Twinrix = 0 "
						If Request.Form("txtTSpot") = 1 Then strSQL = strSQL & ", TSpot = 1 " Else strSQL = strSQL & ", TSpot = 0 "
						If Request.Form("txtPrevnar") = 1 Then strSQL = strSQL & ", Prevnar = 1 " Else strSQL = strSQL & ", Prevnar = 0 "
						If Request.Form("txtEGD") = 1 Then strSQL = strSQL & ", EGD = 1 " Else strSQL = strSQL & ", EGD = 0 "
						If Request.Form("txtCOLON") = 1 Then strSQL = strSQL & ", COLON = 1 " Else strSQL = strSQL & ", COLON = 0 "
						If Request.Form("txtDEXA") = 1 Then strSQL = strSQL & ", DEXA = 1 " Else strSQL = strSQL & ", DEXA = 0 "
						If Request.Form("txtHepA") = 1 Then strSQL = strSQL & ", HepA = 1 " Else strSQL = strSQL & ", HepA = 0 "
						If Request.Form("txtHepA2") = 1 Then strSQL = strSQL & ", HepA2 = 1 " Else strSQL = strSQL & ", HepA2 = 0 "
						If Request.Form("txtHepB") = 1 Then strSQL = strSQL & ", HepB = 1 " Else strSQL = strSQL & ", HepB = 0 "
						If Request.Form("txtHepB2") = 1 Then strSQL = strSQL & ", HepB2 = 1 " Else strSQL = strSQL & ", HepB2 = 0 "
						If Request.Form("txtHepB3") = 1 Then strSQL = strSQL & ", HepB3 = 1 " Else strSQL = strSQL & ", HepB3 = 0 "
						If Request.Form("txtHepBboost") = 1 Then strSQL = strSQL & ", HepBBoost = 1 " Else strSQL = strSQL & ", HepBBoost = 0 "
						If Request.Form("txtTetanus") = 1 Then strSQL = strSQL & ", Tetanus = 1 " Else strSQL = strSQL & ", Tetanus = 0 "
						If Request.Form("txtTBTreat") = 1 Then strSQL = strSQL & ", TBTreat = 1 " Else strSQL = strSQL & ", TBTreat = 0 "
						If Request.Form("txtMMR") = 1 Then strSQL = strSQL & ", MMR = 1 " Else strSQL = strSQL & ", MMR = 0 "
						If Request.Form("txtPneumovax") = 1 Then strSQL = strSQL & ", Pneumovax = 1 " Else strSQL = strSQL & ", Pneumovax = 0 "
						If Request.Form("txt24HrUr") = 1 Then strSQL = strSQL & ", [24HrUr] = 1 " Else strSQL = strSQL & ", [24HrUr] = 0 "
						If Request.Form("txtMammo") = 1 Then strSQL = strSQL & ", Mammo = 1 " Else strSQL = strSQL & ", Mammo = 0 "
						If Request.Form("txtPAP") = 1 Then strSQL = strSQL & ", PAP = 1 " Else strSQL = strSQL & ", PAP = 0 "
						If Request.Form("txtDental") = 1 Then strSQL = strSQL & ", Dental = 1 " Else strSQL = strSQL & ", Dental = 0 "
						If Request.Form("txtFinancial") = 1 Then strSQL = strSQL & ", Financial = 1 " Else strSQL = strSQL & ", Financial = 0 "
						If Request.Form("txtChemDepend") = 1 Then strSQL = strSQL & ", ChemDepend = 1 " Else strSQL = strSQL & ", ChemDepend = 0 "
						If Request.Form("txtIOP") = 1 Then strSQL = strSQL & ", IOP = 1 " Else strSQL = strSQL & ", IOP = 0 "
						If Request.Form("txtMaintIOP") = 1 Then strSQL = strSQL & ", MaintIOP = 1 " Else strSQL = strSQL & ", MaintIOP = 0 "
						If Request.Form("txtMaintOCD") = 1 Then strSQL = strSQL & ", MaintOCD = 1 " Else strSQL = strSQL & ", MaintOCD = 0 "
						If Request.Form("txtMaintPsych") = 1 Then strSQL = strSQL & ", MaintPsych = 1 " Else strSQL = strSQL & ", MaintPsych = 0 "
						If Request.Form("txtMinNarcotic") = 1 Then strSQL = strSQL & ", MinNarcotic = 1 " Else strSQL = strSQL & ", MinNarcotic = 0 "
						If Request.Form("txtMaintCommRecovery") = 1 Then strSQL = strSQL & ", MaintCommRecovery = 1 " Else strSQL = strSQL & ", MaintCommRecovery = 0 "
						If Request.Form("txtOutptCD") = 1 Then strSQL = strSQL & ", OutptCD = 1 " Else strSQL = strSQL & ", OutptCD = 0 "
						If Request.Form("txtCDRelapsePrev") = 1 Then strSQL = strSQL & ", CDRelapsePrev = 1 " Else strSQL = strSQL & ", CDRelapsePrev = 0 "
						If Request.Form("txtCDatLevel") = 1 Then strSQL = strSQL & ", CDatLevel = 1 " Else strSQL = strSQL & ", CDatLevel = 0 "
						If Request.Form("txtMethadone") = 1 Then strSQL = strSQL & ", Methadone = 1 " Else strSQL = strSQL & ", Methadone = 0 "
						If Request.Form("txtInptreat") = 1 Then strSQL = strSQL & ", Inptreat = 1 " Else strSQL = strSQL & ", Inptreat = 0 "
						If Request.Form("txtCommunityRecovery") = 1 Then strSQL = strSQL & ", CommunityRecovery = 1 " Else strSQL = strSQL & ", CommunityRecovery = 0 "
						If Request.Form("txtCarePlan") = 1 Then strSQL = strSQL & ", CarePlan = 1 " Else strSQL = strSQL & ", CarePlan = 0 "
						If Request.Form("txtAdvanceDirective") = 1 Then strSQL = strSQL & ", AdvanceDirective = 1 " Else strSQL = strSQL & ", AdvanceDirective = 0 "
						If Request.Form("txtPain") = 1 Then strSQL = strSQL & ", Pain = 1 " Else strSQL = strSQL & ", Pain = 0 "
						If Request.Form("txtSCCAOncology") = 1 Then strSQL = strSQL & ", SCCAOncology = 1 " Else strSQL = strSQL & ", SCCAOncology = 0 "
						If Request.Form("txtRHeartCath") = 1 Then strSQL = strSQL & ", RHeartCath = 1 " Else strSQL = strSQL & ", RHeartCath = 0 "
						If Request.Form("txtPainDone") = 1 Then strSQL = strSQL & ", PainDone = 1 " Else strSQL = strSQL & ", Paindone = 0 "
						If Request.Form("txtEstPain") = 1 Then strSQL = strSQL & ", EstPain = 1 " Else strSQL = strSQL & ", EstPain = 0 "
						If Request.Form("txtNoSmoking") = 1 Then strSQL = strSQL & ", NoSmoking = 1 " Else strSQL = strSQL & ", NoSmoking = 0 "
						If Request.Form("txtContinueNoSmoking") = 1 Then strSQL = strSQL & ", ContinueNoSmoking = 1 " Else strSQL = strSQL & ", ContinueNoSmoking = 0 "
						If Request.Form("txtRecommNoSmoking") = 1 Then strSQL = strSQL & ", RecommNoSmoking = 1 " Else strSQL = strSQL & ", RecommNoSmoking = 0 "
						If Request.Form("txtPsych") = 1 Then strSQL = strSQL & ", Psych = 1 " Else strSQL = strSQL & ", Psych = 0 "
						If Request.Form("txtPsychTreat") = 1 Then strSQL = strSQL & ", PsychTreat = 1 " Else strSQL = strSQL & ", PsychTreat = 0 "
						If Request.Form("txtReleaseInfo") = 1 Then strSQL = strSQL & ", ReleaseInfo = 1 " Else strSQL = strSQL & ", ReleaseInfo = 0 "
						If Request.Form("txtToxScreen") = 1 Then strSQL = strSQL & ", ToxScreen = 1 " Else strSQL = strSQL & ", ToxScreen = 0 "
						If Request.Form("txtUrineScreens") = 1 Then strSQL = strSQL & ", UrineScreens = 1 " Else strSQL = strSQL & ", UrineScreens = 0 "
						If Request.Form("txtUrineCotNic") = 1 Then strSQL = strSQL & ", UrineCotNic = 1 " Else strSQL = strSQL & ", UrineCotNic = 0 "
						strSQL = strSQL & ", Consult = '" &Cstr(newstr(Request.Form("txtConsult"))) & "'"
						strSQL = strSQL & ", Consult2 = '" &Cstr(newstr(Request.Form("txtConsult2"))) & "'"
						strSQL = strSQL & ", Consult3 = '" &Cstr(newstr(Request.Form("txtConsult3"))) & "'"
						strSQL = strSQL & ", Bullet1 = '" &Cstr(newstr(Request.Form("txtBullet1"))) & "'"
						strSQL = strSQL & ", Bullet1Text = '" &Cstr(newstr(Request.Form("txtBullet1text"))) & "'"
						strSQL = strSQL & ", Bullet2 = '" &Cstr(newstr(Request.Form("txtBullet2"))) & "'"
						strSQL = strSQL & ", Bullet2Text = '" &Cstr(newstr(Request.Form("txtBullet2text"))) & "'"
						strSQL = strSQL & ", Bullet3 = '" &Cstr(newstr(Request.Form("txtBullet3"))) & "'"
						strSQL = strSQL & ", Bullet3Text = '" &Cstr(newstr(Request.Form("txtBullet3text"))) & "'"
						strSQL = strSQL & ", Bullet1PickList = '" &Cstr(newstr(Request.Form("txtBullet1PickList"))) & "'"
						strSQL = strSQL & ", Bullet2PickList = '" &Cstr(newstr(Request.Form("txtBullet2PickList"))) & "'"
						strSQL = strSQL & ", Bullet3PickList = '" &Cstr(newstr(Request.Form("txtBullet3PickList"))) & "'"

						'Set the Where clause
						strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "


						'Create the command object
						Set objCmd4 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd4.ActiveConnection = oConn
						objCmd4.CommandText = strSQL
						objCmd4.CommandType = adCmdText

						'Execute the command
						objCmd4.Execute

						'Close and dereference database objects
						Set objCmd4 = Nothing
					
					
					If Request.Form("txtCancelFutureApt") = 1 Then	
						
						'Sent notification email to shedulors to cancel all future appointments

						    Set myMail=CreateObject("CDO.Message")
							myMail.Subject="MAX: Recent Patient Status Update"
							myMail.From=Session("user_id")&"@u.washington.edu"
							myMail.Cc=Session("user_id")&"@u.washington.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
					
							myMail.TextBody=objRS2("LastName")&", "&objRS2("FirstName")&" U"&objRS2("HospitalNum")&": Selection Committee decided to cancel all future appointments."
										
							myMail.To="mclanier@u.washington.edu; tresamcd@u.washington.edu"
							myMail.Send

							
							set myMail=nothing
						
						End IF

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE CommitteeConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "WLastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", Decision = '"& Cstr(newstr(Request.Form("txtDecision"))) & "'"
                    if len(Request.Form("txtCommComments"))>0 then
					strSQL = strSQL & ", CommComments = '"& Cstr(newstr(Request.Form("txtCommComments"))) & "'"
					End If
					strSQL = strSQL & ", DenyOption = '" &Cstr(Request.Form("txtDenyOption")) & "'"
					If Request.Form("txtCancelFutureApt") = 1 Then
					strSQL = strSQL & ", CancelFutureApt = 1 "
					End If

					strSQL = strSQL & ", DeferredDays = '" &Cstr(Request.Form("txtDeferredDays")) & "'"

					If Request.Form("txtReasonMedical") = 1 Then
					strSQL = strSQL & ", ReasonMedical = 1 "
					Else
					strSQL = strSQL & ", ReasonMedical = 0 "
					End If
					If Request.Form("txtReasonMedInd") = 1 Then
					strSQL = strSQL & ", ReasonMedInd = 1 "
					Else
					strSQL = strSQL & ", ReasonMedInd = 0 "
					End If
					If Request.Form("txtReasonHCC") = 1 Then
					strSQL = strSQL & ", ReasonHCC = 1 "
					Else
					strSQL = strSQL & ", ReasonHCC = 0 "
					End If
					If Request.Form("txtReasonPulmonary") = 1 Then
					strSQL = strSQL & ", ReasonPulmonary = 1 "
					Else
					strSQL = strSQL & ", ReasonPulmonary = 0 "
					End If
					If Request.Form("txtReasonETOH") = 1 Then
					strSQL = strSQL & ", ReasonETOH = 1 "
					Else
					strSQL = strSQL & ", ReasonETOH = 0 "
					End If
					If Request.Form("txtReasonDrug") = 1 Then
					strSQL = strSQL & ", ReasonDrug = 1 "
					Else
					strSQL = strSQL & ", ReasonDrug = 0 "
					End If
					If Request.Form("txtReasonPsychSo") = 1 Then
					strSQL = strSQL & ", ReasonPsychSo = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychSo = 0 "
					End If
					If Request.Form("txtReasonWeight") = 1 Then
					strSQL = strSQL & ", ReasonWeight = 1 "
					Else
					strSQL = strSQL & ", ReasonWeight = 0 "
					End If
					If Request.Form("txtReasonFin") = 1 Then
					strSQL = strSQL & ", ReasonFin = 1 "
					Else
					strSQL = strSQL & ", ReasonFin = 0 "
					End If
					If Request.Form("txtReasonSmoking") = 1 Then
					strSQL = strSQL & ", ReasonSmoking = 1 "
					Else
					strSQL = strSQL & ", ReasonSmoking = 0 "
					End If
					If Request.Form("txtReasonCancer") = 1 Then
					strSQL = strSQL & ", ReasonCancer = 1 "
					Else
					strSQL = strSQL & ", ReasonCancer = 0 "
					End If
					If Request.Form("txtReasonCardiac") = 1 Then
					strSQL = strSQL & ", ReasonCardiac = 1 "
					Else
					strSQL = strSQL & ", ReasonCardiac = 0 "
					End If
					If Request.Form("txtReasonNonCompl") = 1 Then
					strSQL = strSQL & ", ReasonNonCompl = 1 "
					Else
					strSQL = strSQL & ", ReasonNonCompl = 0 "
					End If
					If Request.Form("txtReasonPsychia") = 1 Then
					strSQL = strSQL & ", ReasonPsychia = 1 "
					Else
					strSQL = strSQL & ", ReasonPsychia = 0 "
					End If
					If Request.Form("txtReasonTooEarly") = 1 Then
					strSQL = strSQL & ", ReasonTooEarly = 1 "
					Else
					strSQL = strSQL & ", ReasonTooEarly = 0 "
					End If
					If Request.Form("txtReasonNutrition") = 1 Then
					strSQL = strSQL & ", ReasonNutrition = 1 "
					Else
					strSQL = strSQL & ", ReasonNutrition = 0 "
					End If
					If Request.Form("txtReasonHomeSupport") = 1 Then
					strSQL = strSQL & ", ReasonHomeSupport = 1 "
					Else
					strSQL = strSQL & ", ReasonHomeSupport = 0 "
					End If
					If Request.Form("txtReasonNS") = 1 Then
					strSQL = strSQL & ", ReasonNS = 1 "
					Else
					strSQL = strSQL & ", ReasonNS = 0 "
					End If

					strSQL = strSQL & ", OtherReason = '" &Cstr(newstr(Request.Form("txtOtherReason"))) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & Request.QueryString("Conf")&") "

					'Create the command object
					Set objCmd4 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = strSQL
					objCmd4.CommandType = adCmdText

					'Execute the command
					objCmd4.Execute

					'Close and dereference database objects
					Set objCmd4 = Nothing

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", Malignancy = '" &Cstr(Request.Form("txtMalignancy")) & "'"
					strSQL = strSQL & ", TypeMalignancy = '" &Cstr(Request.Form("txtTypeMalignancy")) & "'"
					strSQL = strSQL & ", MedUrgency = '"& Cstr(Request.Form("txtMedUrgency")) & "'"
					strSQL = strSQL & ", Diabetes = '"& Cstr(Request.Form("txtDiabetes")) & "'"
					strSQL = strSQL & ", DialysisType = '" &Cstr(Request.Form("txtDialysis")) & "'"
					strSQL = strSQL & ", AnginaCAD = '" &Cstr(Request.Form("txtAngina")) & "'"
					strSQL = strSQL & ", SysHypertension = '" &Cstr(Request.Form("txtSysHTN")) & "'"
					strSQL = strSQL & ", CVD = '" &Cstr(Request.Form("txtCVD")) & "'"
					strSQL = strSQL & ", PVD = '" &Cstr(Request.Form("txtPVD")) & "'"
					strSQL = strSQL & ", Smoked = '" &Cstr(Request.Form("txtSmoked")) & "'"
					strSQL = strSQL & ", SmokingHx = '" &Cstr(newstr(Request.Form("txtSmokingHx"))) & "'"
					strSQL = strSQL & ", OtherMedHx = '" &Cstr(newstr(Request.Form("txtOtherMed"))) & "'"
					strSQL = strSQL & ", AlcoholHx = '" &Cstr(newstr(Request.Form("txtAlcohol"))) & "'"
					

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PrimDx = '" &Cstr(Request.Form("txtPrimDx")) & "'"
					strSQL = strSQL & ", PrimDxSpecify = '" &Cstr(newstr(Request.Form("txtPrimDxSpecify"))) & "'"
					
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

                   


					
					
					If instr(objRS2("PatientStatus"), "Status 7")=0 and instr(objRS2("PatientStatus"), "Active")=0 and instr(objRS2("PatientStatus"), "Post")=0 and Len(Request.Form("txtDecision"))>0 then
				
					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Request.Form("txtDecision")="Approved Med WU" then
					strSQL = strSQL & " PatientStatus = 'Workup in Progress'"
					Elseif Request.Form("txtDecision")="Approved Pending-Timing" then
					strSQL = strSQL & " PatientStatus = 'Approved Pending Timing'"
					Elseif Request.Form("txtDecision")="Discussed" then
					strSQL = strSQL & " PatientStatus = '" &Cstr(objRS2("PatientStatus")) & "'"
					Elseif Request.Form("txtDecision")="Termination of eval" then
					strSQL = strSQL & " PatientStatus = 'Termination of Evaluation'"
					Else
					strSQL = strSQL & " PatientStatus = '" &Cstr(Request.Form("txtDecision")) & "'"
                    End If
                    
					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					
					End If


					'update additonal Studies table

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE AdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " Study = '"& Cstr(Request.Form("txtStudy"&objRS1("StudyID")))&"'"

						If Len(Request.Form("txtDate"&objRS1("StudyID")))=0 Then
							strSQL = strSQL & ", StudyDate = Null"
						Else
							strSQL = strSQL & ", StudyDate = '"& Cstr(Request.Form("txtDate"&objRS1("StudyID")))&"'"
						End If

						strSQL = strSQL & ", Other = '"& Cstr(newstr(Request.Form("txtOther"&objRS1("StudyID"))))&"'"
						strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("StudyID"))))&"'"
						If Request.Form("txtAtUW"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", AtUW = 1 "
						Else strSQL = strSQL & ", AtUW = 0 "
						End If
						If Request.Form("txtCompleted"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Completed = 1 "
						Else strSQL = strSQL & ", Completed = 0 "
						End If
						
						If Request.Form("txtLDeferredFor"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", LDeferredFor = 1 "
						Else strSQL = strSQL & ", LDeferredFor = 0 "
						End If
						
						
						If Request.Form("txtReviewed"&objRS1("StudyID"))=1 Then
						strSQL = strSQL & ", Reviewed = 1 "
						strSQL = strSQL & ", ReviewedBy = '"& Cstr(Date) & "' "
						End If


						'Set the Where clause
						strSQL = strSQL & " Where (StudyID =" & objRS1("StudyID")&") "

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

						If Request.Form("txtDelete"&objRS1("StudyID"))=1 then
							Set objRS =  Server.CreateObject("ADODB.Recordset")
							objRS.Open "Select* from AdditionalStudies where (StudyID =" &objRS1("StudyID")&")", oConn, 1, 3
							objRS.Delete

							'Close and dereference database objects
							objRS.Close
							Set objRS = Nothing
						End IF

					

					objRS1.MoveNext
					Loop


					If Len(Request.Form("txtNewStudy"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into AdditionalStudies (ReferralID, Study"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewStudy"))&"' "

						If Len(Request.Form("txtNewDate"))>0 Then
						strInsert = strInsert & ", StudyDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewDate"))&"' "
						End If

						strInsert = strInsert & ", Other"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOther")))&"' "


						strInsert = strInsert & ", Findings"
						strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "
						
						If Request.Form("txtNewAtUW")=1 Then
						strInsert = strInsert & ", AtUW"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewCompleted")=1 Then
						strInsert = strInsert & ", Completed"
						strValues = strValues &", 1 "
						End If
						
						
						If Request.Form("txtNewLDeferredFor")=1 Then
						strInsert = strInsert & ", LDeferredFor"
						strValues = strValues &", 1 "
						End If
						
						If Request.Form("txtNewReviewed")=1 Then
						strInsert = strInsert & ", Reviewed"
						strValues = strValues &", 1 "
						strInsert = strInsert & ", ReviewedBy"
						strValues = strValues &", '"& Cstr(Date) & "' "
						End If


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


					End If

					objRS1.Close
					Set objRS1 = Nothing


				End If


					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					 objRS1.Open "Select* from CommitteeConf where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3 
					
					Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select * from ProposedCommitteeConf where PatientID = "&Request.QueryString("ID")&" and Organ = 'Liver' and CommitteeDate = '"&objRS1("Committee")&"' ", oConn, 1, 3
					
					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * from  qPhysicians Where PatientID =" &Request.QueryString ("ID")&" and  Referring = '1' ", oConn, 1, 3%>
					
					<hr>
					<table border="0" cellpadding="0" cellspacing="0"  bgcolor="#dbdbdb" ID="Table1">
							<tr align="right">
								<td width="30%" align="left" ><Font color="#191995"  size=3><b>Age: <%=objRS2("PatientAge")%> years</b></Font>
								<br><br><Font color="#191995" size=3><b>Weight: <%=objRS("kgWeight")%>kg.</b></Font>
								<br><br><Font color="#191995" size=3><b>BMI: <%If len(objRS("BMI"))>0 then response.Write Round(objRS("BMI"),1)%></b></Font>
								<br><br><Font color="#191995" size=3><b>MELD: <%if not objRS3.EOF then response.write objRS3("MeldScore")&" "&objRS3("MeldDate")%></b></Font></td>
								<td width="30%" align="left"><Font color="#191995"  size=3>	<b>Gender: <%=objRS2("Gender")%></b></Font>
								<br><br><Font color="#191995"  size=3><b>Language: <%=objRS2("PrimLanguage")%> <% If objRS2("Interpreter")=True Then Response.Write  " Interpreter needed"%></b></Font>
								<br><br><Font color="#191995" size=3><b>Height: <%=objRS("cmHeight")%>cm.</b></Font>
								<br><br><Font color="#191995" size=3><b>ABO: <%=objRS("ABO")%></b></Font>
								</td>
								<td width="40%">
								<%
            					Set rs = oConn.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&Request.QueryString("ID")&" ORDER BY PicSeq desc")
            					If rs.EOF Then
                					Response.Write "<img src=../pictures/"&objRS2("HospitalNum")&".jpg border=0 width=300 height=200>"
                				Else
                				   	Response.Write "<img src="&Session("max2Url")&"picDownload.aspx?ID="&Request.QueryString("ID")&"&PicSeq="&rs("PicSeq")&" border=0 width=300 height=200>"
                				End If
					  			rs.Close
					  			Set rs = Nothing
                				%>
								</td>
							</tr>
							<tr><td colspan="3"><Font color="#191995" size=3><b>Referred by: <%If not objRS4.EOF then Response.write objRS4("FName")&" "&objRS4("LName")&", "&objRS4("Address1")&", "&objRS4("City")%></b></Font></td></tr>
					</table>
					

						<%objRS1.Close
					Set objRS1 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing  %>

					<form action="LiverSelectionConf.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>&Conf=<%=Request.QueryString("Conf")%>" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Update">	

						<p><Font color="#191995"  size=3><i>Medical Information</i></font>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
								<td width="38%"><font face="Arial Black"><font color="Purple">Diagnosis</font></td>
								<td width="24%" bgcolor="#dbdbdb">Patient Medical Urgency Status:</td>
								<td  width="38%"><Select name=txtMedUrgency ID="Select1">
											<Option <% If objRS("MedUrgency")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedUrgency")="Active" Then Response.Write "Selected"%>>Active
											<Option <% If objRS("MedUrgency")="Active-Medically urgent" Then Response.Write "Selected"%>>Active-Medically urgent
											<Option <% If objRS("MedUrgency")="Active-Critical Status" Then Response.Write "Selected"%>>Active-Critical Status
											<Option <% If objRS("MedUrgency")="Temporarily Inactive" Then Response.Write "Selected"%>>Temporarily Inactive
											</Select></td>
						</tr>
						<tr ></tr>
						<tr>
									<td bgcolor="#dbdbdb"><font color="Purple">Primary Liver Dx</td>
									<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from LDiagnosis order by LDx", Oconn, 1, 3
								%>
							<td colspan="2"><select name=txtPrimDx>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("LDxCode")&" - "& objRS1("LDx")%>" <% If objRS("PrimDx")=objRS1("LDxCode")&" - "& objRS1("LDx") Then Response.Write "Selected"%>>
							<%=objRS1("LDxCode")&" - "& objRS1("LDx")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
						</tr>
						<tr>		<td align="right" bgcolor="#dbdbdb"><font color="Purple">ICD9/Specify:</td>
									<td colspan="2"><input type=text name=txtPrimDxSpecify maxlength=50 size=44 value="<%=objRS("PrimDxSpecify")%>"></td>
						</tr>
												
						</Table>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td width="18%" bgcolor="#dbdbdb"><font face="Arial Black"><font color="Purple">Diabetes</font></td>
							<td ><Select name=txtDiabetes ID="Select4">
											<Option <% If objRS("Diabetes")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Diabetes")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("Diabetes")="Type I" or objRS("Diabetes")="Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type I
											<Option <% If objRS("Diabetes")="Type II" or objRS("Diabetes")="Non-Insulin Dependent Diabetes" Then Response.Write "Selected"%>>Type II
											<Option <% If objRS("Diabetes")="Type Other" Then Response.Write "Selected"%>>Type Other
											<Option <% If objRS("Diabetes")="Type Unknown" or objRS("Diabetes")="Diabetes, Dependency Unknown" Then Response.Write "Selected"%>>Type Unknown
											<Option <% If objRS("Diabetes")="Diabetes Status Unknown" or objRS("Diabetes")="Unknown" Then Response.Write "Selected"%>>Diabetes Status Unknown
											</Select></td>
						

					</tr>
					<tr></tr>

					<tr>
							<td bgcolor="#dbdbdb"><font face="Arial Black" color="Purple">Dialysis</font></td>
							<td><Select name=txtDialysis ID="Select7">
											<Option <% If objRS("DialysisType")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("DialysisType")="No Dialysis" Then Response.Write "Selected"%>>No Dialysis
											<Option <% If objRS("DialysisType")="Hemodialysis" Then Response.Write "Selected"%>>Hemodialysis
											<Option <% If objRS("DialysisType")="Peritoneal Dialysis" Then Response.Write "Selected"%>>Peritoneal Dialysis
											<Option value="Dialysis-Unknown Type was performed"<% If objRS("DialysisType")="Dialysis-Unknown Type was performed" Then Response.Write "Selected"%>>Unknown Type was performed
											<Option <% If objRS("DialysisType")="Dialysis Status Unknown" or objRS("DialysisType")="Unknown" Then Response.Write "Selected"%>>Dialysis Status Unknown
											</Select></td>
					</tr>

					</table>
					<table ID="Table5">
					<tr></tr>
							<tr>
									<td bgcolor="#dbdbdb" width="24%"><font color="Purple">CAD</td>
									<td ><Select name=txtAngina ID="Select12">
											<Option <% If objRS("AnginaCAD")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AnginaCAD")="No" Then Response.Write "Selected"%>>No
											<Option <% If objRS("AnginaCAD")="Yes, and documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, and no documented Coronary Artery Disease" Then Response.Write "Selected"%>>Yes, and no documented Coronary Artery Disease
											<Option <% If objRS("AnginaCAD")="Yes, but Coronary Artery Disease unknown" or objRS("AnginaCAD")="Angina, Unstable" or objRS("AnginaCAD")="Angina, Stable" or objRS("AnginaCAD")="Angina, Stability Unknown" Then Response.Write "Selected"%>>Yes, but Coronary Artery Disease unknown
											<Option <% If objRS("AnginaCAD")="Status Unknown" or objRS("AnginaCAD")="Unknown" Then Response.Write "Selected"%>>Status Unknown
											</Select></td>
								</tr>
						</Table>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table6">
						<tr></tr>
						<tr>
							<td width="45%" bgcolor="#dbdbdb"><font color="Purple">Drug Treated Systemic Hypertension</td>
							<td width="55%"><input type=radio name=txtSysHTN value="Yes" <% If objRS("SysHypertension")="Yes" Then Response.Write "CHECKED"%> ID="Radio13"> Yes
								<input type=radio name=txtSysHTN value="No" <% If objRS("SysHypertension")="No" Then Response.Write "CHECKED"%> ID="Radio14"> No
								<input type=radio name=txtSysHTN value="Unk" <% If objRS("SysHypertension")="Unk" Then Response.Write "CHECKED"%> ID="Radio15"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td  bgcolor="#dbdbdb"><font color="Purple">Symptomatic Cerebrovascular Disease</td>
							<td ><input type=radio name=txtCVD value="Yes" <% If objRS("CVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio19"> Yes
								<input type=radio name=txtCVD value="No" <% If objRS("CVD")="No" Then Response.Write "CHECKED"%> ID="Radio20"> No
								<input type=radio name=txtCVD value="Unk" <% If objRS("CVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio21"> Unk</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb"><font color="Purple">Symptomatic Peripheral Vascular Disease</td>
							<td ><input type=radio name=txtPVD value="Yes" <% If objRS("PVD")="Yes" Then Response.Write "CHECKED"%> ID="Radio28"> Yes
								<input type=radio name=txtPVD value="No" <% If objRS("PVD")="No" Then Response.Write "CHECKED"%> ID="Radio29"> No
								<input type=radio name=txtPVD value="Unk" <% If objRS("PVD")="Unk" Then Response.Write "CHECKED"%> ID="Radio30"> Unk</td>
						</tr>
						<tr></tr>

						<tr>
						<td bgcolor="#dbdbdb" ><font color="Purple">Any known malignancies?</td>
						<td ><input type=radio name=txtMalignancy value="Yes" <% If objRS("Malignancy")="Yes" Then Response.Write "CHECKED"%> ID="Radio51"> Yes
								<input type=radio name=txtMalignancy value="No" <% If objRS("Malignancy")="No" Then Response.Write "CHECKED"%> ID="Radio52"> No
								<input type=radio name=txtMalignancy value="Unk" <% If objRS("Malignancy")="Unk" Then Response.Write "CHECKED"%> ID="Radio53"> Unk
						<font color="Purple">if Yes, Type:</font><Select name=txtTypeMalignancy ID="Select13">
											<Option <% If objRS("TypeMalignancy")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TypeMalignancy")="Skin Melanoma" Then Response.Write "Selected"%>>Skin Melanoma
											<Option <% If objRS("TypeMalignancy")="Skin Non-Melanoma" Then Response.Write "Selected"%>>Skin Non-Melanoma
											<Option  <% If objRS("TypeMalignancy")="CNS Tumor" Then Response.Write "Selected"%>>CNS Tumor
											<Option  <% If objRS("TypeMalignancy")="Genitourinary" Then Response.Write "Selected"%>>Genitourinary
											<Option  <% If objRS("TypeMalignancy")="Breast" Then Response.Write "Selected"%>>Breast
											<Option <% If objRS("TypeMalignancy")="Thyroid" Then Response.Write "Selected"%>>Thyroid
											<Option  <% If objRS("TypeMalignancy")="Tongue/Throat/Larynx" Then Response.Write "Selected"%>>Tongue/Throat/Larynx
											<Option  <% If objRS("TypeMalignancy")="Lung" Then Response.Write "Selected"%>>Lung
											<Option <% If objRS("TypeMalignancy")="Leukemia/Lymphoma" Then Response.Write "Selected"%>>Leukemia/Lymphoma
											<Option  <% If objRS("TypeMalignancy")="Liver" Then Response.Write "Selected"%>>Liver
											<Option  <% If objRS("TypeMalignancy")="Other" Then Response.Write "Selected"%>>Other
											</Select>
						</td>

					</tr>
					<tr></tr>


						</table>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table9">
						<tr></tr>
						<tr>	<td width="45%" bgcolor="#dbdbdb">Smoking History: Has Patient ever Smoked?</td>
								<td width="55%"><input type=radio name=txtSmoked value="Yes" <% If objRS("Smoked")="Yes" Then Response.Write "CHECKED"%> ID="Radio46"> Yes
								<input type=radio name=txtSmoked value="No" <% If objRS("Smoked")="No" Then Response.Write "CHECKED"%> ID="Radio47"> No
								<input type=radio name=txtSmoked value="Unk" <% If objRS("Smoked")="Unk" Then Response.Write "CHECKED"%> ID="Radio48"> Unk
								</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">If Yes, Smoking History Details:</td>
							<td ><input type=text name=txtSmokingHx maxlength=200 size=44 value="<%=objRS("SmokingHx")%>" ID="Text11"></td>
						</tr>
						<tr>
							<td  bgcolor="#dbdbdb">Alcohol History:</td>
							<td  ><input type=text name=txtAlcohol maxlength=200 size=64 value="<%=objRS("AlcoholHx")%>" ID="Text3"></td>
						</tr>
						</table>
						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table10">
						<tr></tr>
						<tr>
							<td width="16%"  bgcolor="#dbdbdb">Other Medical History:</td>
							<td width="84%" ><textarea rows=2 cols=55 name=txtOtherMed ID="Textarea2"><%=objRS("OtherMedHx")%></textarea></td>
						</tr>
						
					</table>

			   
					<p><Font color="#191995"  size=3><i>Testing/Consult Information</i></font>

					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qAdditionalStudies"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute%>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table14">
							<tr><td bgcolor="#dbdbdb" width="2%" align="center">Delete</td>
								<td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">RN Reviewed</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">Completed</td>
								<td bgcolor="#dbdbdb" width="2%" align="center">SC Deferred For</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
							</tr>
							<tr><td></td>
								<td align="center"><Select name=txtNewStudy>
											<Option>
											<Option>ABGs
											<Option>ABO
											<Option>Advance Directives/POA
											<Option>Biopsy
											<Option>Blood Draw
											<Option>Bone and Joint Consult
											<Option>Bone Scan
											<Option>Bubble Study
											<Option>BVI&Uroflow
											<Option>Cardiac Consult
											<Option>Cardiac Stress Test
											<Option>Care Plan
											<Option>Chemical Dependency Eval
											<Option>Chest CT 
											<Option>Colon
											<Option>Community Recovery
											<Option>Coronary Angio
											<Option>24CrCL/Total Protein
											<Option>CT
											<Option>Abdominal CT
											<Option>Abdominal CT Multi-phase
											<Option>CTA
											<Option>CXR
											<Option>D&A Assessment
											<Option>Dental
											<Option>Dermatology Consult
											<Option>Dexascan
											<Option>Diabetic Care Center
											<Option>Duplex Carotid Arterial
											<Option>Duplex Iliac, Low Ext Artery
											<Option>Duplex Carotid, Iliac, Low Ext Artery
											<Option>ECHO
											<Option>Education
											<Option>EGD
											<Option>EKG
											<Option>ERCP
											<Option>EUS
											<Option>GFR
											<Option>GI
											<Option>GYN Consult
											<Option>HCC-Outside Scans
											<Option>Hematology Consult
											<Option>Hepatology Consult
											<Option>ID Consult
											<Option>Intensive Outpt Program
											<Option>LVWBP, LVWSR, 1st ABO
											<Option>Make ABG/PFTs
											<Option>Mammogram
											<Option>Molina Labs
											<Option>Molina Vascular
											<Option>MRI
											<Option>MRI Multi-phase
											<Option>Neurology Consult
											<Option>Nutritional Evaluation
											<Option>Oncology Consult
											<Option>Ophthalmology
											<Option>Pain Consult
											<Option>Pap Smear
											<Option>PFT
											<Option>PPD skin test
											<Option>Pre-Anesthesia
											<Option>Pre-OLT
											<Option>PSA
											<Option>Psych
											<Option>Pulm Consult
											<Option>PVD
											<Option>Quantiferon - QFTB
											<Option>R:R Variability
											<Option>Relapse Prevention
											<Option>Renal Consult
											<Option>Renal US
											<Option>Right Heart Cath
											<Option>Social Work Evaluation
											<Option>Tx Surgical Consult
											<Option>Tx Education
											<Option>TIPS
											<Option>TIPS US
											<Option>Transvaginal US
											<Option>T-Spot
											<Option>Urine Tox
											<Option>Urology Consult
											<Option>US
											<Option>Vaccinations
											<Option>VCUG
											<Option>Other specify
											</Select>
											<input type=text name=txtNewOther maxlength=250 size=20 ></td>
								<td align="center"><input type=checkbox name=txtNewAtUW value=1></td>			
								<td align="center"><input type=checkbox name=txtNewReviewed value=1></td>			
								<td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=checkbox name=txtNewCompleted value=1 ID="Checkbox5"></td>			
								<td align="center"><input type=checkbox name=txtNewLDeferredFor value=1 ID="Checkbox23"></td>			
								<td align="center"><textarea rows=4 cols=60 name=txtNewFindings></textarea></td>

							</tr>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><input type=checkbox name="txtDelete<%=objRS4("StudyID")%>" value=1 ID="Checkbox7"></td>			
								<td align="center"><Select name="txtStudy<%=objRS4("StudyID")%>" >
											<Option <% If objRS4("Study")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("Study")="ABGs" Then Response.Write "Selected"%>>ABGs
											<Option <% If objRS4("Study")="ABO" Then Response.Write "Selected"%>>ABO
											<Option <% If objRS4("Study")="Advance Directives/POA" Then Response.Write "Selected"%>>Advance Directives/POA
											<Option <% If objRS4("Study")="Biopsy" Then Response.Write "Selected"%>>Biopsy
											<Option <% If objRS4("Study")="Blood Draw" Then Response.Write "Selected"%>>Blood Draw
											<Option <% If objRS4("Study")="Bone and Joint Consult" Then Response.Write "Selected"%>>Bone and Joint Consult
											<Option <% If objRS4("Study")="Bone Scan" Then Response.Write "Selected"%>>Bone Scan
											<Option <% If objRS4("Study")="Bubble Study" Then Response.Write "Selected"%>>Bubble Study
											<Option <% If objRS4("Study")="BVI&Uroflow" Then Response.Write "Selected"%>>BVI&Uroflow
											<Option <% If objRS4("Study")="Cardiac Consult" Then Response.Write "Selected"%>>Cardiac Consult
											<Option <% If objRS4("Study")="Cardiac Stress" Then Response.Write "Selected"%>>Cardiac Stress
											<Option <% If objRS4("Study")="Cardiac Stress Test" Then Response.Write "Selected"%>>Cardiac Stress Test
											<Option <% If objRS4("Study")="Care Plan" Then Response.Write "Selected"%>>Care Plan
											<Option <% If objRS4("Study")="Chemical Dependency Eval" Then Response.Write "Selected"%>>Chemical Dependency Eval
											<Option <% If objRS4("Study")="Chest CT" Then Response.Write "Selected"%>>Chest CT
											<Option <% If objRS4("Study")="Coronary Angio" Then Response.Write "Selected"%>>Coronary Angio
											<Option <% If objRS4("Study")="Colon" Then Response.Write "Selected"%>>Colon
											<Option <% If objRS4("Study")="Community Recovery" Then Response.Write "Selected"%>>Community Recovery
											<Option <% If objRS4("Study")="24CrCL/Total Protein" Then Response.Write "Selected"%>>24CrCL/Total Protein
											<Option <% If objRS4("Study")="CT" Then Response.Write "Selected"%>>CT
											<Option <% If objRS4("Study")="CT Abdomen" Then Response.Write "Selected"%>>CT Abdomen
											<Option <% If objRS4("Study")="Abdominal CT" Then Response.Write "Selected"%>>Abdominal CT
											<Option <% If objRS4("Study")="Abdominal CT Multi-phase" Then Response.Write "Selected"%>>Abdominal CT Multi-phase
											<Option <% If objRS4("Study")="CT Chest" Then Response.Write "Selected"%>>CT Chest
											<Option <% If objRS4("Study")="CTA" Then Response.Write "Selected"%>>CTA
											<Option <% If objRS4("Study")="CXR" Then Response.Write "Selected"%>>CXR
											<Option <% If objRS4("Study")="D&A Assessment" Then Response.Write "Selected"%>>D&A Assessment
											<Option <% If objRS4("Study")="Dental" Then Response.Write "Selected"%>>Dental
											<Option <% If objRS4("Study")="Dermatology Consult" Then Response.Write "Selected"%>>Dermatology Consult
											<Option <% If objRS4("Study")="Dexascan" Then Response.Write "Selected"%>>Dexascan
											<Option <% If objRS4("Study")="Dietary" Then Response.Write "Selected"%>>Dietary
											<Option <% If objRS4("Study")="Diabetic Care Center" Then Response.Write "Selected"%>>Diabetic Care Center
											<Option <% If objRS4("Study")="Duplex Carotid Arterial" Then Response.Write "Selected"%>>Duplex Carotid Arterial
											<Option <% If objRS4("Study")="Duplex Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="Duplex Carotid, Iliac, Low Ext Artery" Then Response.Write "Selected"%>>Duplex Carotid, Iliac, Low Ext Artery
											<Option <% If objRS4("Study")="ECHO" Then Response.Write "Selected"%>>ECHO
											<Option <% If objRS4("Study")="Education" Then Response.Write "Selected"%>>Education
											<Option <% If objRS4("Study")="EGD" Then Response.Write "Selected"%>>EGD
											<Option <% If objRS4("Study")="EKG" Then Response.Write "Selected"%>>EKG
											<Option <% If objRS4("Study")="ERCP" Then Response.Write "Selected"%>>ERCP
											<Option <% If objRS4("Study")="EUS" Then Response.Write "Selected"%>>EUS
											<Option <% If objRS4("Study")="GFR" Then Response.Write "Selected"%>>GFR
											<Option <% If objRS4("Study")="HCC-Outside Scans" Then Response.Write "Selected"%>>HCC-Outside Scans
											<Option <% If objRS4("Study")="GI" Then Response.Write "Selected"%>>GI
											<Option <% If objRS4("Study")="GYN Consult" Then Response.Write "Selected"%>>GYN Consult
											<Option <% If objRS4("Study")="Hepatology Consult" Then Response.Write "Selected"%>>Hepatology Consult
											<Option <% If objRS4("Study")="Hematology Consult" Then Response.Write "Selected"%>>Hematology Consult
											<Option <% If objRS4("Study")="ID Consult" Then Response.Write "Selected"%>>ID Consult
											<Option <% If objRS4("Study")="Intensive Outpt Program" Then Response.Write "Selected"%>>Intensive Outpt Program
											<Option <% If objRS4("Study")="LVWBP, LVWSR, 1st ABO" Then Response.Write "Selected"%>>LVWBP, LVWSR, 1st ABO
											<Option <% If objRS4("Study")="Mammogram" Then Response.Write "Selected"%>>Mammogram
											<Option <% If objRS4("Study")="Make ABG/PFTs" Then Response.Write "Selected"%>>Make ABG/PFTs
											<Option <% If objRS4("Study")="Molina Labs" Then Response.Write "Selected"%>>Molina Labs
											<Option <% If objRS4("Study")="Molina Vascular" Then Response.Write "Selected"%>>Molina Vascular
											<Option <% If objRS4("Study")="MRI" Then Response.Write "Selected"%>>MRI
											<Option <% If objRS4("Study")="MRI Multi-phase" Then Response.Write "Selected"%>>MRI Multi-phase
											<Option <% If objRS4("Study")="Neurology Consult" Then Response.Write "Selected"%>>Neurology Consult
											<Option <% If objRS4("Study")="Nutritional Evaluation" Then Response.Write "Selected"%>>Nutritional Evaluation
											<Option <% If objRS4("Study")="Oncology Consult" Then Response.Write "Selected"%>>Oncology Consult
											<Option <% If objRS4("Study")="Ophthalmology" Then Response.Write "Selected"%>>Ophthalmology
											<Option <% If objRS4("Study")="Pain Consult" Then Response.Write "Selected"%>>Pain Consult
											<Option <% If objRS4("Study")="Pap Smear" Then Response.Write "Selected"%>>Pap Smear
											<Option <% If objRS4("Study")="PFT" Then Response.Write "Selected"%>>PFT
											<Option <% If objRS4("Study")="PPD skin test" Then Response.Write "Selected"%>>PPD skin test
											<Option <% If objRS4("Study")="Pre-Anesthesia" Then Response.Write "Selected"%>>Pre-Anesthesia
											<Option <% If objRS4("Study")="Pre-OLT" Then Response.Write "Selected"%>>Pre-OLT
											<Option <% If objRS4("Study")="Psych" Then Response.Write "Selected"%>>Psych											
											<Option <% If objRS4("Study")="PSA" Then Response.Write "Selected"%>>PSA											
											<Option <% If objRS4("Study")="Pulm Consult" Then Response.Write "Selected"%>>Pulm Consult
											<Option <% If objRS4("Study")="PVD" Then Response.Write "Selected"%>>PVD
											<Option <% If objRS4("Study")="Quantiferon - QFTB" Then Response.Write "Selected"%>>Quantiferon - QFTB
											<Option <% If objRS4("Study")="R:R Variability" Then Response.Write "Selected"%>>R:R Variability
											<Option <% If objRS4("Study")="Relapse Prevention" Then Response.Write "Selected"%>>Relapse Prevention
											<Option <% If objRS4("Study")="Renal Consult" Then Response.Write "Selected"%>>Renal Consult
											<Option <% If objRS4("Study")="Renal US" Then Response.Write "Selected"%>>Renal US
											<Option <% If objRS4("Study")="Right Heart Cath" Then Response.Write "Selected"%>>Right Heart Cath
											<Option <% If objRS4("Study")="Social Work" Then Response.Write "Selected"%>>Social Work
											<Option <% If objRS4("Study")="Social Work Evaluation" Then Response.Write "Selected"%>>Social Work Evaluation
											<Option <% If objRS4("Study")="Surgeon Talk" Then Response.Write "Selected"%>>Surgeon Talk
											<Option <% If objRS4("Study")="Urine Tox" Then Response.Write "Selected"%>>Urine Tox
											<Option <% If objRS4("Study")="Urology Consult" Then Response.Write "Selected"%>>Urology Consult
											<Option <% If objRS4("Study")="US" Then Response.Write "Selected"%>>US
											<Option <% If objRS4("Study")="Tx Education" Then Response.Write "Selected"%>>Tx Education
											<Option <% If objRS4("Study")="Tx Surgical Consult" or  objRS4("Study")="Tx Surgeon Talk"  Then Response.Write "Selected"%>>Tx Surgical Consult
											<Option <% If objRS4("Study")="TIPS" Then Response.Write "Selected"%>>TIPS
											<Option <% If objRS4("Study")="TIPS US" Then Response.Write "Selected"%>>TIPS US
											<Option <% If objRS4("Study")="Transvaginal US" Then Response.Write "Selected"%>>Transvaginal US
											<Option <% If objRS4("Study")="T-Spot" Then Response.Write "Selected"%>>T-Spot
											<Option <% If objRS4("Study")="Vaccinations" Then Response.Write "Selected"%>>Vaccinations
											<Option <% If objRS4("Study")="VCUG" Then Response.Write "Selected"%>>VCUG
											<Option <% If objRS4("Study")="Other specify" Then Response.Write "Selected"%>>Other specify
											</Select>
										<input type=text name="txtOther<%=objRS4("StudyID")%>" maxlength=250 size=20 value="<%=objRS4("Other")%>"></td>
								<td align="center"><input type=checkbox name="txtAtUW<%=objRS4("StudyID")%>" value=1 <% If objRS4("AtUW") Then Response.Write "CHECKED"%> ></td>			
								<td align="center"><input type=checkbox name="txtReviewed<%=objRS4("StudyID")%>" value=1 <% If objRS4("Reviewed") Then Response.Write "CHECKED DISABLED"%> ><br /><%=objRS4("ReviewedBy")%></td>			
								<td align="center"><input type=text name="txtDate<%=objRS4("StudyID")%>" size=10 onBlur="validate_date(this,'Study Date')" maxlength=10 value="<%=objRS4("StudyDate")%>"></td>
								<td align="center"><input type=checkbox name="txtCompleted<%=objRS4("StudyID")%>" value=1 <% If objRS4("Completed") Then Response.Write "CHECKED"%> ID="Checkbox6"></td>			
								<td align="center"><input type=checkbox name="txtLDeferredFor<%=objRS4("StudyID")%>" value=1 <% If objRS4("LDeferredFor") Then Response.Write "CHECKED"%> ID="Checkbox25"></td>			
								<td align="center"><textarea rows=4 cols=60 name="txtFindings<%=objRS4("StudyID")%>"><%=objRS4("Findings")%></textarea></td>

							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>

					<%
						objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						
						
						objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing%>
					
					 <p><Font color="#191995"  size=3><i>Decision</i></font>

					<hr color="#191995">

					    <%Set objRS =  Server.CreateObject("ADODB.Recordset")
					      objRS.Open "Select* from CommitteeConf where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3 %>
					   <Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table13">

					    <tr>
					    <td bgcolor="#dbdbdb">Decision</td>
								<td ><Select name=txtDecision >
											<Option <% If objRS("Decision")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Decision")="Approved" Then Response.Write "Selected"%>>Approved
											<Option <% If objRS("Decision")="Approved Med WU" Then Response.Write "Selected"%>>Approved Med WU
											<Option <% If objRS("Decision")="Approved Pending" Then Response.Write "Selected"%>>Approved Pending
											<Option <% If objRS("Decision")="Approved Pending-Timing" Then Response.Write "Selected"%>>Approved Pending-Timing
											<Option <% If objRS("Decision")="Deferred" Then Response.Write "Selected"%>>Deferred
											<Option <% If objRS("Decision")="Denied" Then Response.Write "Selected"%>>Denied
											<Option <% If objRS("Decision")="Discussed" Then Response.Write "Selected"%>>Discussed
											<Option <% If objRS("Decision")="Termination of eval" Then Response.Write "Selected"%>>Termination of eval
											</Select>
					    </tr>
					    <tr>	<td><i>If Denied:</i></td>
								<td ><Select name=txtDenyOption ID="Select2">
											<Option <% If objRS("DenyOption")="" Then Response.Write "Selected"%>>
											<Option  <% If objRS("DenyOption")="Can be re-referred if issues resolved" Then Response.Write "Selected"%>>Can be re-referred if issues resolved
											<Option  <% If objRS("DenyOption")="Cannot be re-referred" Then Response.Write "Selected"%>>Cannot be re-referred
											</Select>
									<% if objRS("CancelFutureApt") then %>	
									<font face="Wingdings" size="+2">ü</font>Cancel all future appointments	
									<% Else %>
									<input type=checkbox name="txtCancelFutureApt" value=1>Cancel all future appointments	
									<%end if %>	
											</td>
						</tr>
						<tr>
								
								<td ><i>If Deferred:</i></td>
								<td>for <input type=text name=txtDeferredDays maxlength=50 size=3 value="<%=objRS("DeferredDays")%>" ID="Text27"> days</td>


						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Comments <br /><i>(will post in Communications)</i>:</td>
								<%if Len(objRS("CommComments"))>0 then%>
								<td ><%=objRS("CommComments")%><br></td>
								<%else%>
								<td ><textarea rows=3 cols=50 name=txtCommComments ID="Textarea9"><%=objRS("CommComments")%></textarea><br></td>
								<%end If%>
						</tr>
                        <tr></tr>
					</Table>
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.CommitteeConfPendings where (ConfID =" & Request.QueryString("Conf")&")", oConn, 1, 3%>

						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr>
								<td colspan="5" bgcolor="#dbdbdb"><font face="Arial Black">LIST OF ITEMS PENDING</font></td>

						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Medical</font></td>

						</tr>
						<tr><td width="20%"><input type=checkbox name="txtABDCT" value=1 <%if not objRS1.EOF then if objRS1("ABDCT") then Response.Write "CHECKED"%> ID="Checkbox79">Abd CT</td>
							<td width="20%"><input type=checkbox name="txtABDMRI" value=1 <%if not objRS1.EOF then if objRS1("ABDMRI") then Response.Write "CHECKED"%> ID="Checkbox96">Abd MRI</td>
							<td width="20%" > <input type=checkbox name="txtABG" value=1 <%if not objRS1.EOF then if objRS1("ABG") then Response.Write "CHECKED"%> ID="Checkbox86">ABG</td>
							<td width="20%" ><input type=checkbox name="txtABO" value=1 <%if not objRS1.EOF then if objRS1("ABO") then Response.Write "CHECKED"%> ID="Checkbox75">ABO</td>
							<td width="20%" ><input type=checkbox name="txtAnesthesia" value=1 <%if not objRS1.EOF then if objRS1("Anesthesia") then Response.Write "CHECKED"%> ID="Checkbox124">Anesthesia</td>

						</tr>
						<tr><td  ><input type=checkbox name="txtBoneScan" value=1 <%if not objRS1.EOF then if objRS1("BoneScan") then Response.Write "CHECKED"%> ID="Checkbox125">Bone Scan</td>
							<td ><input type=checkbox name="txtCardiacConsult" value=1 <%if not objRS1.EOF then if objRS1("CardiacConsult") then Response.Write "CHECKED"%> ID="Checkbox148">Cardiac Consult</td>
							<td ><input type=checkbox name="txtChestCT" value=1 <%if not objRS1.EOF then if objRS1("ChestCT") then Response.Write "CHECKED"%> ID="Checkbox159">Chest CT</td>
							<td ><input type=checkbox name="txtCarotidDop" value=1 <%if not objRS1.EOF then if objRS1("CarotidDop") then Response.Write "CHECKED"%> ID="Checkbox80">Carotid Doppler</td>
							<td > <input type=checkbox name="txtChestXRay" value=1 <%if not objRS1.EOF then if objRS1("ChestXRay") then Response.Write "CHECKED"%> ID="Checkbox82">Chest X-Ray</td>
							
						</tr>
						<tr><td>  <input type=checkbox name="txtColon" value=1 <%if not objRS1.EOF then if objRS1("Colon") then Response.Write "CHECKED"%> ID="Checkbox99">Colon</td>
							<td>  <input type=checkbox name="txtCoronaryAngio" value=1 <%if not objRS1.EOF then if objRS1("CoronaryAngio") then Response.Write "CHECKED"%> ID="Checkbox26">Coronary Angiogram</td>
						    <td>  <input type=checkbox name="txtDDC" value=1 <%if not objRS1.EOF then if objRS1("DDC") then Response.Write "CHECKED"%> ID="Checkbox131">DDC</td>
						    <td>  <input type=checkbox name="txtDental" value=1 <%if not objRS1.EOF then if objRS1("Dental") then Response.Write "CHECKED"%> ID="Checkbox105">Dental</td>
							<td > <input type=checkbox name="txtDEXA" value=1 <%if not objRS1.EOF then if objRS1("DEXA") then Response.Write "CHECKED"%> ID="Checkbox101">DEXA</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtDTAP" value=1 <%if not objRS1.EOF then if objRS1("DTAP") then Response.Write "CHECKED"%> ID="Checkbox88">DTAP</td>
							<td > <input type=checkbox name="txtECHO" value=1 <%if not objRS1.EOF then if objRS1("ECHO") then Response.Write "CHECKED"%> ID="Checkbox24">ECHO</td>
							<td > <input type=checkbox name="txtEGD" value=1 <%if not objRS1.EOF then if objRS1("EGD") then Response.Write "CHECKED"%> ID="Checkbox98">EGD</td>
							
						    <td > <input type=checkbox name="txtEKG" value=1 <%if not objRS1.EOF then if objRS1("EKG") then Response.Write "CHECKED"%> ID="Checkbox87">EKG</td>
							<td > <input type=checkbox name="txtFinClear" value=1 <%if not objRS1.EOF then if objRS1("FinClear") then Response.Write "CHECKED"%> ID="Checkbox132">Fin Clearance</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtFinancial" value=1 <%if not objRS1.EOF then if objRS1("Financial") then Response.Write "CHECKED"%> ID="Checkbox121">Fin Concerns</td>
							<td > <input type=checkbox name="txtHeadCT" value=1 <%if not objRS1.EOF then if objRS1("HeadCT") then Response.Write "CHECKED"%> ID="Checkbox126">Head CT</td>
							<td > <input type=checkbox name="txtHeadMRI" value=1 <%if not objRS1.EOF then if objRS1("HeadMRI") then Response.Write "CHECKED"%> ID="Checkbox127">Head MRI</td>
							<td > <input type=checkbox name="txtHepA" value=1 <%if not objRS1.EOF then if objRS1("HepA") then Response.Write "CHECKED"%> ID="Checkbox102">Hep A</td>
							<td > <input type=checkbox name="txtHepA2" value=1 <%if not objRS1.EOF then if objRS1("HepA2") then Response.Write "CHECKED"%> ID="Checkbox128">Hep A #2</td>
							
						</tr>
						<tr><td > <input type=checkbox name="txtHepB" value=1 <%if not objRS1.EOF then if objRS1("HepB") then Response.Write "CHECKED"%> ID="Checkbox103">Hep B</td>
							<td > <input type=checkbox name="txtHepB2" value=1 <%if not objRS1.EOF then if objRS1("HepB2") then Response.Write "CHECKED"%> ID="Checkbox129">Hep B #2</td>
							<td > <input type=checkbox name="txtHepB3" value=1 <%if not objRS1.EOF then if objRS1("HepB3") then Response.Write "CHECKED"%> ID="Checkbox130">Hep B #3</td>
							<td > <input type=checkbox name="txtHepBBoost" value=1 <%if not objRS1.EOF then if objRS1("HepBBoost") then Response.Write "CHECKED"%> ID="Checkbox29">Hep B booster</td>
						    <td > <input type=checkbox name="txtIDConsult" value=1 <%if not objRS1.EOF then if objRS1("IDConsult") then Response.Write "CHECKED"%> ID="Checkbox149">ID Consult</td>
						    
						</tr>
						<tr><td ><input type=checkbox name="txtInfluenza" value=1 <%if not objRS1.EOF then if objRS1("Influenza") then Response.Write "CHECKED"%> ID="Checkbox74">Influenza</td>
							<td ><input type=checkbox name="txtLVOPP" value=1 <%if not objRS1.EOF then if objRS1("LVOPP") then Response.Write "CHECKED"%> ID="Checkbox166">LVOPP</td>
							<td>  <input type=checkbox name="txtMammo" value=1 <%if not objRS1.EOF then if objRS1("Mammo") then Response.Write "CHECKED"%> ID="Checkbox17">Mammo</td>
							<td > <input type=checkbox name="txtMMR" value=1 <%if not objRS1.EOF then if objRS1("MMR") then Response.Write "CHECKED"%> ID="Checkbox20">MMR</td>
							
						    <td > <input type=checkbox name="txtNutrition" value=1 <%if not objRS1.EOF then if objRS1("Nutrition") then Response.Write "CHECKED"%> ID="Checkbox107">Nutrition F/U</td>
							
						</tr>
						<tr><td>  <input type=checkbox name="txtPAP" value=1 <%if not objRS1.EOF then if objRS1("PAP") then Response.Write "CHECKED"%> ID="Checkbox100">PAP</td>
							<td ><input type=checkbox name="txtPFT" value=1 <%if not objRS1.EOF then if objRS1("PFT") then Response.Write "CHECKED"%> ID="Checkbox123">PFT</td>
							<td ><input type=checkbox name="txtPneumovax" value=1 <%if not objRS1.EOF then if objRS1("Pneumovax") then Response.Write "CHECKED"%> ID="Checkbox81">Pneumovax</td>
							<td>  <input type=checkbox name="txtPPD" value=1 <%if not objRS1.EOF then if objRS1("PPD") then Response.Write "CHECKED"%> ID="Checkbox85">PPD</td>
							<td > <input type=checkbox name="txtPreLTx" value=1 <%if not objRS1.EOF then if objRS1("PreLTx") then Response.Write "CHECKED"%> ID="Checkbox92">Pre-Liver Tx</td>
							
						</tr>
						<tr> <td>  <input type=checkbox name="txtPreOLT" value=1 <%if not objRS1.EOF then if objRS1("PreOLT") then Response.Write "CHECKED"%> ID="Checkbox122">Pre-OLT</td>
						   <td > <input type=checkbox name="txtPrevnar" value=1 <%if not objRS1.EOF then if objRS1("Prevnar") then Response.Write "CHECKED"%> ID="Checkbox144">Prevnar</td>
						     <td>  <input type=checkbox name="txtPulmonary" value=1 <%if not objRS1.EOF then if objRS1("Pulmonary") then Response.Write "CHECKED"%> ID="Checkbox27">Pulmonary Consult</td>
						   <td > <input type=checkbox name="txtQuantiferon" value=1 <%if not objRS1.EOF then if objRS1("Quantiferon") then Response.Write "CHECKED"%> ID="Checkbox139">Quantiferon</td>
						    <td>  <input type=checkbox name="txtRHeartCath" value=1 <%if not objRS1.EOF then if objRS1("RHeartCath") then Response.Write "CHECKED"%> ID="Checkbox162">Right Heart Cath</td>
							
						</tr>
						<tr>   <td>  <input type=checkbox name="txtSCCAOncology" value=1 <%if not objRS1.EOF then if objRS1("SCCAOncology") then Response.Write "CHECKED"%> ID="Checkbox34">SCCA Oncology</td>
							<td>  <input type=checkbox name="txtStressTest" value=1 <%if not objRS1.EOF then if objRS1("StressTest") then Response.Write "CHECKED"%> ID="Checkbox84">StressTest</td>
							<td > <input type=checkbox name="txtSurgEval" value=1 <%if not objRS1.EOF then if objRS1("SurgEval") then Response.Write "CHECKED"%> ID="Checkbox93">Surg Eval</td>
							<td>  <input type=checkbox name="txtTBTreat" value=1 <%if not objRS1.EOF then if objRS1("TBTreat") then Response.Write "CHECKED"%> ID="Checkbox104">TB Treat</td>
						     <td>  <input type=checkbox name="txtTetanus" value=1 <%if not objRS1.EOF then if objRS1("Tetanus") then Response.Write "CHECKED"%> ID="Checkbox83">Tdap</td>
						        
						</tr>
						<tr>    <td>  <input type=checkbox name="txtTXEdClass" value=1 <%if not objRS1.EOF then if objRS1("TXEdClass") then Response.Write "CHECKED"%> ID="Checkbox95">TX Ed Class</td>
							    <td > <input type=checkbox name="txtUSTIPS" value=1 <%if not objRS1.EOF then if objRS1("USTIPS") then Response.Write "CHECKED"%> ID="Checkbox97">US TIPS</td>
						        <td > <input type=checkbox name="txtTSpot" value=1 <%if not objRS1.EOF then if objRS1("TSpot") then Response.Write "CHECKED"%> ID="Checkbox142">TSpot</td>
						        <td > <input type=checkbox name="txtTwinrix" value=1 <%if not objRS1.EOF then if objRS1("Twinrix") then Response.Write "CHECKED"%> ID="Checkbox164">Twinrix</td>
						        
						        <td > <input type=checkbox name="txtVagUS" value=1 <%if not objRS1.EOF then if objRS1("VagUS") then Response.Write "CHECKED"%> ID="Checkbox163">Vag US</td>
						        
						</tr>
                        <tr>    <td > <input type=checkbox name="txtVascular" value=1 <%if not objRS1.EOF then if objRS1("Vascular") then Response.Write "CHECKED"%> ID="Checkbox33">Vascular Consult</td>
						        <td > <input type=checkbox name="txtVZV" value=1 <%if not objRS1.EOF then if objRS1("VZV") then Response.Write "CHECKED"%> ID="Checkbox39">VZV</td>
						        <td > <input type=checkbox name="txtZoster" value=1 <%if not objRS1.EOF then if objRS1("Zoster") then Response.Write "CHECKED"%> ID="Checkbox40">Zoster</td>
								<td> <input type=checkbox name="txt24HrUr" value=1 <%if not objRS1.EOF then if objRS1("24HrUr") then Response.Write "CHECKED"%> ID="Checkbox41">24Hr Ur</td>

						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Chemical Dependency</font></td>

						</tr>
						<tr>
							<td > <input type=checkbox name="txtChemDepend" value=1 <%if not objRS1.EOF then if objRS1("ChemDepend") then Response.Write "CHECKED"%> ID="Checkbox19">CD Eval</td>
								<td>  <input type=checkbox name="txtIOP" value=1 <%if not objRS1.EOF then if objRS1("IOP") then Response.Write "CHECKED"%> ID="Checkbox21">IOP</td>
								<td > <input type=checkbox name="txtOutptCD" value=1 <%if not objRS1.EOF then if objRS1("OutptCD") then Response.Write "CHECKED"%> ID="Checkbox30">Outpt CD Treatmt</td>
								<td>  <input type=checkbox name="txtCDRelapsePrev" value=1 <%if not objRS1.EOF then if objRS1("CDRelapsePrev") then Response.Write "CHECKED"%> ID="Checkbox31">Relapse Prev</td>
								<td>  <input type=checkbox name="txtCDatLevel" value=1 <%if not objRS1.EOF then if objRS1("CDatLevel") then Response.Write "CHECKED"%> ID="Checkbox32">Treatmt at level rec</td>
						</tr>
						<tr>
								<td>  <input type=checkbox name="txtInptreat" value=1 <%if not objRS1.EOF then if objRS1("Inptreat") then Response.Write "CHECKED"%> ID="Checkbox108">Inpt Treatment</td>
								<td>  <input type=checkbox name="txtMaintCommRecovery" value=1 <%if not objRS1.EOF then if objRS1("MaintCommRecovery") then Response.Write "CHECKED"%> ID="Checkbox109">Maintain Comm. Recovery</td>
								<td>  <input type=checkbox name="txtMaintIOP" value=1 <%if not objRS1.EOF then if objRS1("MaintIOP") then Response.Write "CHECKED"%> ID="Checkbox110">Maintain IOP</td>
								<td>  <input type=checkbox name="txtMaintOCD" value=1 <%if not objRS1.EOF then if objRS1("MaintOCD") then Response.Write "CHECKED"%> ID="Checkbox111">Maintain Outpt CD</td>
								<td>  <input type=checkbox name="txtCommunityRecovery" value=1 <%if not objRS1.EOF then if objRS1("CommunityRecovery") then Response.Write "CHECKED"%> ID="Checkbox115">Comm. Recovery</td>
								
						</tr>
						<tr>
						    <td> <input type=checkbox name="txtSCA" value=1 <%if not objRS1.EOF then if objRS1("SCA") then Response.Write "CHECKED"%> ID="Checkbox152">Signed Contract. Agreemnt</td>
						    <td> <input type=checkbox name="txtToxScreen" value=1 <%if not objRS1.EOF then if objRS1("ToxScreen") then Response.Write "CHECKED"%> ID="Checkbox158">Tox Screen</td>
						    <td> <input type=checkbox name="txtUrineScreens" value=1 <%if not objRS1.EOF then if objRS1("UrineScreens") then Response.Write "CHECKED"%> ID="Checkbox28">3 Urine Drug Screens</td>
						    <td></td>
						    <td></td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Social Work</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtCarePlan" value=1 <%if not objRS1.EOF then if objRS1("CarePlan") then Response.Write "CHECKED"%> ID="Checkbox116">Care Plan</td>
							<td > <input type=checkbox name="txtAdvanceDirective" value=1 <%if not objRS1.EOF then if objRS1("AdvanceDirective") then Response.Write "CHECKED"%> ID="Checkbox117">Advanced Directive</td>
							<td>  <input type=checkbox name="txtReleaseInfo" value=1 <%if not objRS1.EOF then if objRS1("ReleaseInfo") then Response.Write "CHECKED"%> ID="Checkbox133">Release Info</td>
						    <td > <input type=checkbox name="txtSW" value=1 <%if not objRS1.EOF then if objRS1("SW") then Response.Write "CHECKED"%> ID="Checkbox157">SW F/U</td>
							<td>  <input type=checkbox name="txtMedCompliance" value=1 <%if not objRS1.EOF then if objRS1("MedCompliance") then Response.Write "CHECKED"%> ID="Checkbox167">Meds Compliance</td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Psychiatric</font></td>

						</tr>
						<tr>
						    <td><input type=checkbox name="txtMaintPsych" value=1 <%if not objRS1.EOF then if objRS1("MaintPsych") then Response.Write "CHECKED"%> ID="Checkbox112">Maintain Psych Treat</td>
						    <td > <input type=checkbox name="txtPsych" value=1 <%if not objRS1.EOF then if objRS1("Psych") then Response.Write "CHECKED"%> ID="Checkbox118">Psych Eval</td>
							<td > <input type=checkbox name="txtPsychTreat" value=1 <%if not objRS1.EOF then if objRS1("PsychTreat") then Response.Write "CHECKED"%> ID="Checkbox119">Psych Treat</td>
							<td></td>
						    <td></td>
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Pain</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtMethadone" value=1 <%if not objRS1.EOF then if objRS1("Methadone") then Response.Write "CHECKED"%> ID="Checkbox113">Methadone</td>
						    <td > <input type=checkbox name="txtMinNarcotic" value=1 <%if not objRS1.EOF then if objRS1("MinNarcotic") then Response.Write "CHECKED"%> ID="Checkbox114">Min. Narcotic</td>
                            <td>  <input type=checkbox name="txtPain" value=1 <%if not objRS1.EOF then if objRS1("Pain") then Response.Write "CHECKED"%> ID="Checkbox137">Pain C/S</td>
							<td>  <input type=checkbox name="txtPainDone" value=1 <%if not objRS1.EOF then if objRS1("PainDone") then Response.Write "CHECKED"%> ID="Checkbox150">Pain C/S Rec</td>
							<td>  <input type=checkbox name="txtEstPain" value=1 <%if not objRS1.EOF then if objRS1("EstPain") then Response.Write "CHECKED"%> ID="Checkbox151">Est. Pain Care</td>
                            
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Tobacco</font></td>

						</tr>
						<tr>
						    <td > <input type=checkbox name="txtNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("NoSmoking") then Response.Write "CHECKED"%> ID="Checkbox134">Stop Smoking</td>
							<td > <input type=checkbox name="txtContinueNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("ContinueNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox135">Maintain No Smoking</td>
							<td > <input type=checkbox name="txtRecommNoSmoking" value=1 <%if not objRS1.EOF then if objRS1("RecommNoSmoking") then Response.Write "CHECKED"%> ID="Checkbox136">Recommand No Smoking</td>
							<td colspan="2">  <input type=checkbox name="txtUrineCotNic" value=1 <%if not objRS1.EOF then if objRS1("UrineCotNic") then Response.Write "CHECKED"%> ID="Checkbox22">Urine Cotinine/Nicotine</td>
							
						</tr>
						<tr>
								<td colspan="5" ><font face="Arial Black">Other</font></td>

						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 value="<%=objRS1("Consult")%>" ID="Text10"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult maxlength=50 size=30 ID="Text13"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 value="<%=objRS1("Consult2")%>" ID="Text17"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult2 maxlength=50 size=30 ID="Text20"> Department</td>
								<%end If%>
						</tr>
						<tr><%If  not objRS1.EOF then %>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 value="<%=objRS1("Consult3")%>" ID="Text7"> Department</td>
								<%Else%>
								<td colspan="5"> Consult with <input type=text name=txtConsult3 maxlength=50 size=30 ID="Text9"> Department</td>
								<%end If%>
						</tr>
						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 value="<%=objRS1("Bullet1")%>" >
										<Select name=txtBullet1PickList >
											<Option <% If objRS1("Bullet1PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet1PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet1PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet1PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea23"><%=objRS1("Bullet1Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet1 maxlength=50 size=30 >
									<Select name=txtBullet1PickList ID="Select8">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet1Text ID="Textarea24"></textarea></td>
								</tr>

							<%end If%>

						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 value="<%=objRS1("Bullet2")%>" ID="Text4">
										<Select name=txtBullet2PickList ID="Select9">
											<Option <% If objRS1("Bullet2PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet2PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet2PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet2PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea10"><%=objRS1("Bullet2Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet2 maxlength=50 size=30 ID="Text5">
									<Select name=txtBullet2PickList ID="Select10">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet2Text ID="Textarea11"></textarea></td>
								</tr>

							<%end If%>
						<%If  not objRS1.EOF then %>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 value="<%=objRS1("Bullet3")%>" ID="Text6">
										<Select name=txtBullet3PickList ID="Select11">
											<Option <% If objRS1("Bullet3PickList")="" Then Response.Write "Selected"%>>
											<Option <% If objRS1("Bullet3PickList")="Dept will contact you" Then Response.Write "Selected"%>>Dept will contact you
											<Option  <% If objRS1("Bullet3PickList")="Contact PCC" Then Response.Write "Selected"%>>Contact PCC
											<Option  <% If objRS1("Bullet3PickList")="Fax to NC" Then Response.Write "Selected"%>>Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5" align="right"><textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea12"><%=objRS1("Bullet3Text")%></textarea></td>
								</tr>
								<%Else%>
								<tr><td colspan="5"><b>Bold title</b> <input type=text name=txtBullet3 maxlength=50 size=30 ID="Text8">
									<Select name=txtBullet3PickList ID="Select3">
											<Option >
											<Option >Dept will contact you
											<Option  >Contact PCC
											<Option  >Fax to NC
											</Select></td>
								</tr>
								<tr>
								<td colspan="5"><textarea rows=3 cols=38 name=txtBullet3Text ID="Textarea13"></textarea></td>
								</tr>

							<%end If%>
						<%if Len(objRS("ItemsPending"))>0 then%>
						<tr><td colspan="5">Other items pending: <%=objRS("ItemsPending")%></td></tr>
						<%end If%>
						</table>

						<hr>
					<%objRS1.Close
					Set objRS1 = Nothing%>


						<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr>
								<td colspan="3" bgcolor="#dbdbdb"><font face="Arial Black">IF DENIED</font></td>

						</tr>
						<tr>
								<td bgcolor="#dbdbdb"  >Reason(s):</td>
								<td colspan="2"></td>
						</tr>
						<tr>
								<td width="35%" ><input type=checkbox name="txtReasonCancer" value=1 <%if objRS("ReasonCancer") then Response.Write "CHECKED"%> ID="Checkbox1">Cancer</td>
								<td width="35%"><input type=checkbox name="txtReasonDrug" value=1 <%if objRS("ReasonDrug") then Response.Write "CHECKED"%> ID="Checkbox2">Illicit drug</td>
								<td width="30%"><input type=checkbox name="txtReasonWeight" value=1 <%if objRS("ReasonWeight") then Response.Write "CHECKED"%> ID="Checkbox3">Overweight</td>
						</tr>
						<tr>
								<td > <input type=checkbox name="txtReasonCardiac" value=1 <%if objRS("ReasonCardiac") then Response.Write "CHECKED"%> ID="Checkbox4">Cardiac</td>
								<td><input type=checkbox name="txtReasonMedical" value=1 <%if objRS("ReasonMedical") then Response.Write "CHECKED"%> ID="Checkbox1">Medical</td>
								<td > <input type=checkbox name="txtReasonPsychia" value=1 <%if objRS("ReasonPsychia") then Response.Write "CHECKED"%> ID="Checkbox2">Psychiatric</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonETOH" value=1 <%if objRS("ReasonETOH") then Response.Write "CHECKED"%> ID="Checkbox3">ETOH</td>
								<td><input type=checkbox name="txtReasonTooEarly" value=1 <%if objRS("ReasonTooEarly") then Response.Write "CHECKED"%> ID="Checkbox8">Medically too early</td>
								<td><input type=checkbox name="txtReasonNutrition" value=1 <%if objRS("ReasonNutrition") then Response.Write "CHECKED"%> ID="Checkbox9">Nutritional high risk</td>
								</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonFin" value=1 <%if objRS("ReasonFin") then Response.Write "CHECKED"%> ID="Checkbox10">Financial</td>
								<td><input type=checkbox name="txtReasonMedInd" value=1 <%if objRS("ReasonMedInd") then Response.Write "CHECKED"%> ID="Checkbox11">No medical indications</td>
								<td ><input type=checkbox name="txtReasonPulmonary" value=1 <%if objRS("ReasonPulmonary") then Response.Write "CHECKED"%> ID="Checkbox12">Pulmonary</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonHCC" value=1 <%if objRS("ReasonHCC") then Response.Write "CHECKED"%> ID="Checkbox13">HCC</td>
								<td><input type=checkbox name="txtReasonNonCompl" value=1 <%if objRS("ReasonNonCompl") then Response.Write "CHECKED"%> ID="Checkbox14">Noncompliance</td>
								<td ><input type=checkbox name="txtReasonSmoking" value=1 <%if objRS("ReasonSmoking") then Response.Write "CHECKED"%> ID="Checkbox15">Smoking</td>
						</tr>
						<tr>
								<td ><input type=checkbox name="txtReasonHomeSupport" value=1 <%if objRS("ReasonHomeSupport") then Response.Write "CHECKED"%> ID="Checkbox16">Home support</td>
								<td ><input type=checkbox name="txtReasonNS" value=1 <%if objRS("ReasonNS") then Response.Write "CHECKED"%> ID="Checkbox18">Not stated</td>
								<td></td>
						</tr>
						<tr>
								<td bgcolor="#dbdbdb">Other reason:</td>
								<td colspan="2"><textarea id="reasontext" rows=3 cols=50 name="txtOtherReason" ID="Textarea3"><%=objRS("OtherReason")%></textarea></td>
						</tr>


						</table>
					<%objRS.Close
		            Set objRS = Nothing %>
		            
		            <hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table11">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset1" NAME="Reset1">
								<%End If%>
								</form></td>

						</tr>
					</table>


				<%	'Close and dereference database objects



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


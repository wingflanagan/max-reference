<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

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
		if (emptyvalidation(txtRefDate,"The Referral Date is empty")==false) {txtRefDate.focus(); return false;};
		if (emptyvalidation(txtLName,"The Last Name of the patient is empty")==false) {txtLName.focus(); return false;};
		if (emptyvalidation(txtFName,"The First Name of the patient is empty")==false) {txtFName.focus(); return false;};
		if (emptyvalidation(txtHospitalNum1,"The Hospital Number is empty")==false) {txtHospitalNum1.focus(); return false;};
		if (emptyvalidation(txtHospitalNum2,"The Hospital Number is incompleted")==false) {txtHospitalNum2.focus(); return false;};
		if (emptyvalidation(txtHospitalNum3,"The Hospital Number is incompleted")==false) {txtHospitalNum3.focus(); return false;};
		if (emptyvalidation(txtHospitalNum4,"The Hospital Number is incompleted")==false) {txtHospitalNum4.focus(); return false;};
		if (emptyvalidation(txtDOBNum,"The Birth Date is empty")==false) {txtDOBNum.focus(); return false;};
		}
		}


<!-- Hide script from old browsers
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

// End script hiding -->


	</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


					<%
					LogAccess "kpl",""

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
					Dim oRS1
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

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					'Set required variables
	                adCmdText = 1
					%>
					<tr>

				<td valign="top" width="597">
                <p>
<%If Request.Form("Action") = "Update" Then

       

        Set objRS = Server.CreateObject("ADODB.Recordset")
		strSQL = "Select * from max_adm.LKDCalls where ReferralDate>DateAdd(day,-30,'"&Date&"')  "
		objRS.Open strSQL, Oconn, 1, 3

	

		Do While not objRS.EOF

        If Request.Form("Selected"&objRS("CallID")) = "Screening" Then


                Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select* from qRecipients order by LastName, FirstName", oConn, 1, 3%>
					<hr>
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr><form onsubmit="return formvalidation(this)" action="wustatus/donorIntakeScreen.asp" method=post name=frmDisplay >
									<input type="hidden" name="Action" value="Add">
									<input type="hidden" name="SelectedCallID" value="<%=objRS("CallID")%>">
						<td width="20%">Date of referral<font color="Red">*</font>: <input type=text name=txtRefDate value="<%=objRS("ReferralDate")%>" size=9 maxlength=10 onBlur="validate_date(this,'Referral Date')" ></td>
						<td width="20%">Date of initial screening: <input type=text name=txtDateScreening size=9 maxlength=10 onBlur="validate_date(this,'Screening Date')"></td>
						<td width="20%">Screening done by: <Select name="txtWhoScreening">
											<Option >
											<Option >Kami Sneddon
											<Option >Paige Kayihan
											<Option >Jennifer Kimball
											</Select></td>
						<td width="40%">Donor Type: <input type=checkbox name="txtDonorAgreeDirected" value=1 >Directed
							<input type=checkbox name="txtDonorAgreeSCH" value=1 >SCH
							<br /><input type=checkbox name="txtDonorAgreeNKR" value=1 >NKR
							<input type=checkbox name="txtDonorAgreeNondirected" value=1 >Non-directed
							<br /><input type=checkbox name="txtDonorAgreeLocalLab" value=1 >Local lab (King County)
							<input type=checkbox name="txtDonorAgreeOutsideLab" value=1 >Outside lab
							</td>
						</tr>
					</Table>
					<hr color="#191995">

						<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td width="20%"><font face="Arial Black">Recipient</font></td>
							<td width="15%" bgcolor="#dbdbdb">Name:</td>
							<td width="65%"><select name=cboRecipientID >
					<option></option>
					<option value="8082">Children's Recipient</option>
					<%
					'Loop through the recordset adding each recipient to the combo box
					Do While Not objRS3.EOF
					%>
					<option value="<%=objRS3("PatientID")%>">
					<%=objRS3("LastName")%>, <%=objRS3("FirstName")&" "&objRS3("MiddleName")%></option>
					<%
					objRS3.MoveNext
					Loop
					%>
					</select></td>
						</tr>

						<tr><td></td>
							<td colspan="2"><font color="Red"><b>Only enter below if Children's Recipient</b></font></td>

						</tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Recipient Name:</td>
							<td><input type=text name="txtChildRecName" size=30  maxlength=50 ID="Text4">
							Recipient Age:<input type=text name="txtChildRecAge" size=5  maxlength=5 ID="Text5"></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Diagnosis:</td>
							<td><input type=text name="txtChildRecDiagnosis" size=60  maxlength=500 ></td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">ABO:<Select name=txtChildRecABO >
											<Option >
											<Option >O
											<Option >A
											<Option >B
											<Option >AB
									</Select></td>
							<td>PRA Class1:<input type=text name="txtChildRecPRA1" size=3 > Class2:<input type=text name="txtChildRecPRA2" size=3 > CMVIgG:<Select name="txtChildRecCMV" >
											<Option >
											<Option >Positive
											<Option >Negative
									</Select></td>
						</tr>
					</table>

					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td width="20%"><p><font face="Arial Black">Donor</font></p></td>
							<td width="15%" bgcolor="#dbdbdb">Relationship:</td>
							<td ><Select name=txtRelated >
											<Option >
							<Option  >Parent
							<Option  >Child
							<Option  >Sibling
							<Option  >Half Sibling
							<Option  >Other blood relative
							<Option >Spouse/S.O.
							<Option >Non-blood relative
							<Option >Unrelated (friend/colleague)
							<Option >Non-directed
							</Select></td>
							<td >Specify:<input type=text name=txtRelation size=21  maxlength=50 ></td>
						</tr>
						<tr></tr>
						<tr><td><%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" >
								<%End If%></td>
							<td bgcolor="#dbdbdb">Note:</td>
							<td colspan="2"><input type=text name="txtRecipientNote" size=60 ></td>
							</tr>
						<tr></tr>
					</table>


					<table border="0" cellpadding="0" cellspacing="0" width="100%" >

						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Last Name <font color="Red">*</font></td>
							<td ></td>
							<td  bgcolor="#dbdbdb" >First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Middle Name</td>
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtLName value="<%=objRS("LName")%>" size=33 maxlength=50 ID="Text1"></td>
							<td ></td>
							<td ><input type=text name=txtFName value="<%=objRS("FName")%>" size=22 maxlength=50 ID="Text2"></td>
							<td ></td>
							<td ><input type=text name=txtMName size=23 maxlength=50 ID="Text3"></td>
						</tr>
						<tr>
							<td width="24%" bgcolor="#dbdbdb" >Hospital Number<font color="Red">*</font></td>
							<td width="2%" ></td>
							<td width="20%" bgcolor="#dbdbdb" >Birth Date <font color="Red">*</font></td>
							<td width="2%" ></td>
							<td bgcolor="#dbdbdb" width="20%">Patient Type <font color="Red">*</font>: </td>
							<td width="2%" ></td>
							<td width="20%"  bgcolor="#dbdbdb" >Patient Status <font color="Red">*</font>: </td>
						</tr>
						<tr>
							<td >U<input type=text name=txtHospitalNum1 size=1  maxlength=1 value=# >-<input type=text name=txtHospitalNum2 size=1  maxlength=2 value=## >-<input type=text name=txtHospitalNum3 size=1  maxlength=2 value=## >-<input type=text name=txtHospitalNum4 size=1  maxlength=2 value=## ></td>
							<td ></td>
							<td ><input type=text name=txtDOBNum size=10  maxlength=10 onBlur="validate_date(this,'DOB Date')"></td>
							<td ></td>
							<td ><Select name="txtType" >
											<Option value="Donor">Donor
											</Select></td>
							<td ></td>
							<td ><Select name=txtPatientStatus >
											<option>New Referral
											</select>
							</td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Home Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Cell Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Work Phone: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Email: </td>

						</tr>
						<tr>
							<td ><input type=text name=txtHPhone size=15  maxlength=17 ></td>
							<td ></td>
							<td ><input type=text name=txtCellPhone size=15 maxlength=17 ></td>
							<td ></td>
							<td ><input type=text name=txtWPhone size=15 maxlength=23 ></td>
							<td ></td>
							<td ><input type=text name=txtEmail size=23 maxlength=50 ></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Address: </td>

							<td ></td>
							<td bgcolor="#dbdbdb" >City: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >State/Zip: </td>

						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtAddress size=35  ></td>
							<td ></td>
							<td ><input type=text name=txtCity size=25 ></td>
							<td ></td>
							<td ><input type=text name=txtState size=10 ><input type=text name=txtZip size=5 ></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >SSN: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" >Gender: </td>
							<td ></td>
							<td bgcolor="#dbdbdb" colspan="3">Language: </td>

						</tr>
						<tr>
							<td ><input type=text name=txtSSN# size=10 ID="Text6"></td>
							<td ></td>
							<td><input type=radio name=txtGender value=F > Female
								<input type=radio name=txtGender value=M > Male</td>
							<td ></td>
							<td colspan="5"><input type=text name=txtPrimLanguage size=20 maxlength=50>
											Interpreter  needed?<input type=checkbox name=chkInterpreter value=1></td>
						</tr>
						</table>



				<table>
						
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">1. Is your intended recipient a patient at UW or Children's? </td>
							<td><input type=radio name=txtUWRecipient value="Yes" > Yes
								<input type=radio name=txtUWRecipient value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb" width="25%">2. Blood type:<Select name=txtABO >
											<Option >
											<Option >O
											<Option >A
											<Option >B
											<Option >AB
									</Select></td>

							<td bgcolor="#dbdbdb" width="30%">Blood type match:</td>
							<td width="45%"><input type=radio name=txtBloodTypeMatch value="Yes"  > Yes
								<input type=radio name=txtBloodTypeMatch value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td bgcolor="#dbdbdb">Height:</td>
							<td><input type=text name=txtFtHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 >ft.
							<input type=text name=txtInHeightInterview maxlength=4 onBlur="checkNumeric(this,0,100,'','.','');"  size=5 >in.
							</td>

							<td bgcolor="#dbdbdb">Weight:<input type=text name=txtLbsWeightInterview maxlength=4 onBlur="checkNumeric(this,0,1000,'','.','');" size=5 >lbs.

								</td>
						</tr>

						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">3. Is the candidate morbidly obese, BMI>35? </td>
							<td><input type=radio name=txtObese value="Yes" > Yes
								<input type=radio name=txtObese value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">4. Have you ever been told that you have high blood pressure?: </td>
							<td><input type=radio name=txtPastHypertension value="Yes, Unknown Duration"  > Yes
								<input type=radio name=txtPastHypertension value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">5. Do you take medications for high blood pressure? </td>
							<td><input type=radio name=txtMedsForHTN value="Yes" > Yes
								<input type=radio name=txtMedsForHTN value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">6. Have you been told that you have diabetes? </td>
							<td><input type=radio name=txtDiabetes value="Yes" > Yes
								<input type=radio name=txtDiabetes value="No" > No
								Treatment:<Select name=txtDiabetesTreatmt >
											<Option >
											<Option  >Insulin
											<Option  >Oral medication
											<Option  >None
											<Option  >Other
											</Select>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">7. Do you take medications for diabetes? </td>
							<td><input type=radio name=txtDiabetesMeds value="Yes"  > Yes
								<input type=radio name=txtDiabetesMeds value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">8. Do your parents, or children or siblings have diabetes? </td>
							<td><input type=radio name=txtFamilyDiabetes value="Yes" > Yes
								<input type=radio name=txtFamilyDiabetes value="No" > No
							</td>
						</tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb"> If female did you  have diabetes during pregnancy? </td>
							<td><input type=radio name=txtPregnantDiabetes value="Yes" > Yes
								<input type=radio name=txtPregnantDiabetes value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">9. Have you ever had kidney stones? </td>
							<td><input type=radio name=txtKidneyStones value="Yes" > Yes
								<input type=radio name=txtKidneyStones value="No" > No
							If Yes: Number <input type=text name=txtNumKStones  size=4  > <br>when <input type=text name=txtWhenKStones  size=30  ></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">10. Have you had more than 2 kidney stones in your lifetime? </td>
							<td><input type=radio name=txtMore2KStones value="Yes" > Yes
								<input type=radio name=txtMore2KStones value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">11. Have you ever had Polycystic Kidney Disease? </td>
							<td><input type=radio name=txtPolycysticKDisease value="Yes" > Yes
								<input type=radio name=txtPolycysticKDisease value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">12. Have you ever had cancer? </td>
							<td><input type=radio name=txtMalignancy value="Yes" > Yes
								<input type=radio name=txtMalignancy value="No" > No
							If Yes what type<Select name=txtTypeMalignancy >
											<Option >
											<Option  >Breast
											<Option  >CNS Tumor
											<Option  >Genitourinary
											<Option  >Kidney
											<Option >Leukemia/Lymphoma
											<Option  >Liver
											<Option  >Lung
											<Option >Ovarian
											<Option >Pancreas
											<Option >Melanoma
											<Option >Skin Non-Melanoma
											<Option >Thyroid
											<Option  >Tongue/Throat/Larynx
											<Option  >Other
											</Select>
											<br>when <input type=text name=txtWhenMalignancy  size=30  ></td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">13. Have you ever had recurrent bladder or kidney infections? </td>
							<td><input type=radio name=txtBladderKInfect value="Yes" > Yes
								<input type=radio name=txtBladderKInfect value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">14. Have you ever been told you had protein or blood in your urine or had other kidney problems? </td>
							<td><input type=radio name=txtBloodPrUrine value="Yes" > Yes
								<input type=radio name=txtBloodPrUrine value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">15. Have you ever had any heart disease? </td>
							<td><input type=radio name=txtHeartDisease value="Yes" ID="Radio1"> Yes
								<input type=radio name=txtHeartDisease value="No" ID="Radio2"> No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">16. Have you ever had a heart attack? </td>
							<td><input type=radio name=txtHeartAttack value="Yes" > Yes
								<input type=radio name=txtHeartAttack value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">17. Have you ever had a stroke? </td>
							<td><input type=radio name=txtStroke value="Yes" > Yes
								<input type=radio name=txtStroke value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">18. Have you ever had a blood clot? </td>
							<td><input type=radio name=txtBloodClot value="Yes" > Yes
								<input type=radio name=txtBloodClot value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">19. Have you ever had hepatitis? </td>
							<td><input type=radio name=txtChronicInfect value="Yes" > Yes
								<input type=radio name=txtChronicInfect value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">20. Have you ever had HIV? </td>
							<td><input type=radio name=txtHasHIV value="Yes" > Yes
								<input type=radio name=txtHasHIV value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">21. Have you ever had an autoimmune disease, such as gout, rheumatoid arthritis, or Lupus? </td>
							<td><input type=radio name=txtJointDisease value="Yes" > Yes
								<input type=radio name=txtJointDisease value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">22. Have you ever had breathing problems? </td>
							<td><input type=radio name=txtBreathingPb value="Yes" > Yes
								<input type=radio name=txtBreathingPb value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">23. Do you have pain for which you take pain medication more than two times per week? </td>
							<td><input type=radio name=txtTakePainMeds value="Yes" > Yes
								<input type=radio name=txtTakePainMeds value="No" > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">24. Do you have a history of or a current mental health diagnosis? </td>
							<td><input type=radio name=txtMentalHealthPb value="Yes"  > Yes
								<input type=radio name=txtMentalHealthPb value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">25. How much alcohol do you drink per week (one drink equals 5oz. wine, 12 oz. beer, or 1.5oz. hard liquor)? </td>
							<td>
							<textarea rows=2 cols=40 name="txtAlcoholDrinks" ></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">26. Have you ever had a problem with alcohol or drugs? </td>
							<td><input type=radio name=txtAlcoholDrugPb value="Yes" > Yes
								<input type=radio name=txtAlcoholDrugPb value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">27. List any other medical problems: </td>
							<td><textarea rows=3 cols=40 name="txtSpecConsider" ></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">28. List any medications (other than vitamins/herbs): </td>
							<td><textarea rows=3 cols=40 name="txtMedications" ></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">29. Have you had gastric bypass surgery? </td>
							<td><input type=radio name=txtGastricBypass value="Yes"  > Yes
								<input type=radio name=txtGastricBypass value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">30. Have you had other surgeries? </td>
							<td><textarea rows=3 cols=40 name="txtSurgeries" ></textarea>
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">31. Requested HP? </td>
							<td><input type=radio name=txtRequestHP value="Yes" > Yes
								<input type=radio name=txtRequestHP value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">32. Are you smoking cigarettes? </td>
							<td><input type=radio name=txtSmoking value="Yes" > Yes
								<input type=radio name=txtSmoking value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">33. In an emergency situation, would you be willing to accept blood products during surgery? </td>
							<td><input type=radio name=txtBloodProducts value="Yes" > Yes
								<input type=radio name=txtBloodProducts value="No"  > No
							</td>
						</tr>
						<tr></tr>
						<tr>
							<td colspan="2" bgcolor="#dbdbdb">34. Patient read the Patient Acknowledgement: </td>
							<td><input type=radio name=txtReadPtAcknowlgmt value="Yes" > Yes
								<input type=radio name=txtReadPtAcknowlgmt value="No"  > No
							</td>
						</tr>
						</tr>

					</Table>
					<hr color="#191995">

					<Table border=0 cellpadding="0" cellspacing="0" width="100%" >
						<tr>
							<td ><p><font face="Arial Black">Scheduling Info</font></p></td>
							<td bgcolor="#dbdbdb">When are you interested in having the first appointment scheduled:</td>
							<td><Select name=txtWhenFirstAppoint>
											<Option >
											<Option >ASAP
											<Option >Not sure
											<Option  ><30 days
											<Option  >1-3 months
											</Select>
											</td>
						</tr>
						<tr></tr>
						<tr><td></td>
							<td bgcolor="#dbdbdb">Do you want to have some tests done locally?</td>
							<td>	<input type=radio name=txtDoLocalTest value="Yes" > Yes
								<input type=radio name=txtDoLocalTest value="No" > No
								</td>
						</tr>
						<tr></tr>
						<tr><td colspan="2" bgcolor="#dbdbdb">Do you want to participate in National Kidney Registry?</td>
							<td>	<input type=radio name=txtNationalKRegistry value="Yes" >Yes
								<input type=radio name=txtNationalKRegistry value="No" >No
								<input type=radio name=txtNationalKRegistry value="Maybe" >Maybe
								</td>
						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb"><input type=checkbox name="txtInformDonorAdvocate" value=1 ID="Checkbox1">Informed patient of Donor Advocate role</td>

						</tr>
						<tr></tr>
						<tr><td colspan="3" bgcolor="#dbdbdb"><input type=checkbox name="txtInformDonorProcess" value=1 ID="Checkbox2">Informed patient of the living donor process, timeline, recovery and risks</td>

						</tr>
						<tr></tr>
						<tr>
							<td width="20%"><p><font face="Arial Black">Additional Info</font></p></td>
							<td colspan="2" ><textarea rows=3 cols=60 name=txtScreeningComments ></textarea></td>
						</tr>
						<tr></tr>
					</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					
				End If
		            objRS.MoveNext
		                Loop


	    objRS.Close
		Set objRS = Nothing
		
End If		

IF Request.Form("btnSubmit") = "Save" Then

       

        Set objRS = Server.CreateObject("ADODB.Recordset")
		strSQL = "Select * from max_adm.LKDCalls where ReferralDate>DateAdd(day,-30,'"&Date&"')  "
		objRS.Open strSQL, Oconn, 1, 3

	

		Do While not objRS.EOF
 

				'Start building the SQL string to update insurance table
				strSQL = "UPDATE max_adm.LKDCalls SET "
				'Add the value to the SQL string
				strSQL = strSQL & "ReferralDate = '"& Cstr(Request.Form("txtReferralDate"&objRS("CallID"))) & "'"

	            If Len(Request.Form("txtAttempt1"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt1 = '"& Cstr(Request.Form("txtAttempt1"&objRS("CallID"))) & "'"
				Else
				strSQL = strSQL & ", Attempt1 = Null"
				End If

				If Len(Request.Form("txtAttempt2"&objRS("CallID")))>0 then
				strSQL = strSQL & ", Attempt2 = '"& Cstr(Request.Form("txtAttempt2"&objRS("CallID"))) & "'"
				Else
				strSQL = strSQL & ", Attempt2 = Null"
				End If

				strSQL = strSQL & ", LName = '"& Cstr(newstr(Request.Form("txtLName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FName = '"& Cstr(newstr(Request.Form("txtFName"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", MedCenter = '"& Cstr(newstr(Request.Form("txtMedCenter"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Outcome = '"& Cstr(newstr(Request.Form("txtOutcome"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", FoundLKDVia = '"& Cstr(newstr(Request.Form("txtFoundLKDVia"&objRS("CallID"))))&"'"
				strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS("CallID"))))&"'"


				'Set the Where clause
				strSQL = strSQL & " Where (CallID =" & objRS("CallID")&") "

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

		objRS.MoveNext
		Loop


	    objRS.Close
		Set objRS = Nothing


		If Len(Request.Form("txtNewReferralDate"))>0 then

	       'Start building the SQL string
					strInsert = "Insert into max_adm.LKDCalls (ReferralDate "
					strValues = "Values ('"& CStr(Request.Form("txtNewReferralDate"))& "'  "


			strInsert = strInsert & ", LName"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewLName")))& "' "



			strInsert = strInsert & ", FName"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewFName")))& "' "



			strInsert = strInsert & ", FoundLKDVia"
			strValues = strValues &", '"& CStr(Request.Form("txtNewFoundLKDVia"))& "' "




			strInsert = strInsert & ", MedCenter"
			strValues = strValues &", '"& CStr(Request.Form("txtNewMedCenter"))& "' "


			If Len(Request.Form("txtNewAttempt1"))>0 Then
			strInsert = strInsert & ", Attempt1"
			strValues = strValues &", '"& CStr(Request.Form("txtNewAttempt1"))& "' "
			End If

			If Len(Request.Form("txtNewAttempt2"))>0 Then
			strInsert = strInsert & ", Attempt2"
			strValues = strValues &", '"& CStr(Request.Form("txtNewAttempt2"))& "' "
			End If


			strInsert = strInsert & ", Outcome"
			strValues = strValues &", '"& CStr(Request.Form("txtNewOutcome"))& "' "



			strInsert = strInsert & ", Comments"
			strValues = strValues &", '"& CStr(newstr(Request.Form("txtNewComments")))& "' "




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

End IF
	
  If Request.Form("btnSubmit") = "Save" or Len(Request.Form("Action"))=0 Then%>
	
	        <p><b>List Living Kidney Donor Calls</b></p>

					<form action="LKDCallLog.asp" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
						
					<input type=submit name=btnSubmit value="Save">
					<Input Type="reset" Value="Reset">

                    Find Donor Firstname <input type=text name="txtFindFirstname" size=15 value=<%=Request.Form("txtFindFirstname") %>> and Lastname <input type=text name="txtFindLastname" size=15 value=<%=Request.Form("txtFindLastname") %>>
                    <input type=submit name=btnSubmit value="Find">
                    
                    <Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Initial Date<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Lastname</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Firstname</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Found out via</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Center</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">1st Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">2nd Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Outcome</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</font></th>
						<th>&nbsp;</th>
					<TR>

					    <TD align="center"><input type=text name="txtNewReferralDate" size=8  onBlur="validate_date(this,'Initial Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewLname" size=15 maxlength=50 ></TD>
						<TD align="center"><input type=text name="txtNewFname" size=15 maxlength=50 ></TD>
						<TD align="center"><Select name=txtNewFoundLKDVia >
											<Option >
											<Option >Print
											<Option >Television
											<Option >Magazine
											<Option >Facebook
											<Option >Linkedin
											<Option >Twitter
											<Option >MatchingDonor.com
											<Option >Family member
											<Option >Friend
											<Option >Significant other
											<Option >Acquaintance
											<Option >Other
											</Select></TD>
						<TD align="center"><Select name=txtNewMedCenter >

											<Option >UWMC
											<Option >SCH
											</Select></TD>
						<TD align="center"><input type=text name="txtNewAttempt1" size=8 onBlur="validate_date(this,'Attempt1 Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewAttempt2" size=8 onBlur="validate_date(this,'Attempt2 Date')"  ></TD>
						<TD align="center"><Select name=txtNewOutcome >
											<Option >
											<Option >No response
											<Option >R/O
											<Option >Info only
											<Option >Proceed with interview
											</Select></TD>
						
						<TD align="center"><textarea rows=2 cols=30 name="txtNewComments"></textarea></TD>
						<td>&nbsp;</td>
						</TR>
                    
                   <% Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where ReferralDate>DateAdd(day,-30,'"&Date&"') order by ReferralDate desc, LName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
						
					
						Do While not objRS.EOF%>

						<TR>
						<TD align="center"><input type=text name="txtReferralDate<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Initial Date')" value=<%=objRS("ReferralDate")%>></TD>
						<TD align="center"><input type=text name="txtLname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("LName")%>"></TD>
						<TD align="center"><input type=text name="txtFname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("FName")%>"></TD>
						<TD align="center"><Select name="txtFoundLKDVia<%=objRS("CallID")%>" >
											<Option <% If objRS("FoundLKDVia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FoundLKDVia")="Print" Then Response.Write "Selected"%>>Print
											<Option <% If objRS("FoundLKDVia")="Television" Then Response.Write "Selected"%>>Television
											<Option <% If objRS("FoundLKDVia")="Magazine" Then Response.Write "Selected"%>>Magazine
											<Option <% If objRS("FoundLKDVia")="Facebook" Then Response.Write "Selected"%>>Facebook
											<Option <% If objRS("FoundLKDVia")="Linkedin" Then Response.Write "Selected"%>>Linkedin
											<Option <% If objRS("FoundLKDVia")="Twitter" Then Response.Write "Selected"%>>Twitter
											<Option <% If objRS("FoundLKDVia")="MatchingDonor.com" Then Response.Write "Selected"%>>MatchingDonor.com
											<Option <% If objRS("FoundLKDVia")="Family member" Then Response.Write "Selected"%>>Family member
											<Option <% If objRS("FoundLKDVia")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("FoundLKDVia")="Significant other" Then Response.Write "Selected"%>>Significant other
											<Option <% If objRS("FoundLKDVia")="Acquaintance" Then Response.Write "Selected"%>>Acquaintance
											<Option <% If objRS("FoundLKDVia")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
						<TD align="center"><Select name="txtMedCenter<%=objRS("CallID")%>" >
											<Option <% If objRS("MedCenter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCenter")="UWMC" Then Response.Write "Selected"%>>UWMC
											<Option <% If objRS("MedCenter")="SCH" Then Response.Write "Selected"%>>SCH
											</Select></TD>
						<TD align="center"><input type=text name="txtAttempt1<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt1 Date')" maxlength=50 value=<%=objRS("Attempt1")%>></TD>
						<TD align="center"><input type=text name="txtAttempt2<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt2 Date')" maxlength=50 value=<%=objRS("Attempt2")%>></TD>
						<TD align="center"><Select name="txtOutcome<%=objRS("CallID")%>" >
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="No response" Then Response.Write "Selected"%>>No response
											<Option <% If objRS("Outcome")="R/O" Then Response.Write "Selected"%>>R/O
											<Option <% If objRS("Outcome")="Info only" Then Response.Write "Selected"%>>Info only
											<Option <% If objRS("Outcome")="Proceed with interview" Then Response.Write "Selected"%>>Proceed with interview
											</Select></TD>
						<TD align="center"><textarea rows=2 cols=30 name="txtComments<%=objRS("CallID")%>"><%=objRS("Comments")%></textarea></TD>
						<TD align="center">
						<% If Len(objRS("PatientID"))>0 then%>

						<%Else%>
						<%If Request.Form("btnSubmit") = "Save" or Len(Request.Form("Action"))=0 Then %>
						    <input type="submit"  name="Selected<%=objRS("CallID")%>" value="Screening">
						<%end If %>    
						<%End If%>
						                    </TD>

						</TR>
							<%objRS.MoveNext
							Loop
							
							objRS.Close
					Set objRS = Nothing%>

						</table>
                         </form>

   <% elseIf Request.Form("btnSubmit") = "Find" or Request.Form("btnSubmit") = "Preview" then%>
    
                <p><b>List Living Kidney Donor Calls</b></p>

					<form action="LKDCallLog.asp" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="NoUpdate">	
							
                    
					<%If Len(Request.Form("txtStartDate"))>0 and Len(Request.Form("txtEndDate"))>0 then
					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where ReferralDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' order by ReferralDate desc, LName "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3

					Elseif Len(Request.Form("txtFindLastname"))>0 and Len(Request.Form("txtFindFirstname"))>0 then
					
					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where LName like '%"&Request.Form("txtFindLastname")&"%' and FName like '%"&Request.Form("txtFindFirstname")&"%' order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3
						
					Elseif Len(Request.Form("txtFindFirstname"))>0 then
					
					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where FName like '%"&Request.Form("txtFindFirstname")&"%' order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3	
						
					Elseif Len(Request.Form("txtFindLastname"))>0  then
					
					    Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from max_adm.LKDCalls where LName like '%"&Request.Form("txtFindLastname")&"%'  order by LName, ReferralDate desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3	


					End If	%>
					
					<Table border=1 >
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Initial Date<font color="Red">*</font></th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Lastname</th>
						<th  bgcolor="#dbdbdb" align="center"><font size="-1">Firstname</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Found out via</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Center</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">1st Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">2nd Attempt</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Outcome</th>
						<th bgcolor="#dbdbdb" align="center"><font size="-1">Comments</font></th>
						<th>&nbsp;</th>
					<TR>

					    <TD align="center"><input type=text name="txtNewReferralDate" size=8  onBlur="validate_date(this,'Initial Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewLname" size=15 maxlength=50 ></TD>
						<TD align="center"><input type=text name="txtNewFname" size=15 maxlength=50 ></TD>
						<TD align="center"><Select name=txtNewFoundLKDVia >
											<Option >
											<Option >Print
											<Option >Television
											<Option >Magazine
											<Option >Facebook
											<Option >Linkedin
											<Option >Twitter
											<Option >MatchingDonor.com
											<Option >Family member
											<Option >Friend
											<Option >Significant other
											<Option >Acquaintance
											<Option >Other
											</Select></TD>
						<TD align="center"><Select name=txtNewMedCenter >

											<Option >UWMC
											<Option >SCH
											</Select></TD>
						<TD align="center"><input type=text name="txtNewAttempt1" size=8 onBlur="validate_date(this,'Attempt1 Date')"  ></TD>
						<TD align="center"><input type=text name="txtNewAttempt2" size=8 onBlur="validate_date(this,'Attempt2 Date')"  ></TD>
						<TD align="center"><Select name=txtNewOutcome >
											<Option >
											<Option >No response
											<Option >R/O
											<Option >Info only
											<Option >Proceed with interview
											</Select></TD>
						
						<TD align="center"><textarea rows=2 cols=30 name="txtNewComments"></textarea></TD>
						<td>&nbsp;</td>
						</TR>
					
				 <%
					
						Do While not objRS.EOF%>

						<TR>
						<TD align="center"><input type=text name="txtReferralDate<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Initial Date')" value=<%=objRS("ReferralDate")%>></TD>
						<TD align="center"><input type=text name="txtLname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("LName")%>"></TD>
						<TD align="center"><input type=text name="txtFname<%=objRS("CallID")%>" size=15 maxlength=50 value="<%=objRS("FName")%>"></TD>
						<TD align="center"><Select name="txtFoundLKDVia<%=objRS("CallID")%>" >
											<Option <% If objRS("FoundLKDVia")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("FoundLKDVia")="Print" Then Response.Write "Selected"%>>Print
											<Option <% If objRS("FoundLKDVia")="Television" Then Response.Write "Selected"%>>Television
											<Option <% If objRS("FoundLKDVia")="Magazine" Then Response.Write "Selected"%>>Magazine
											<Option <% If objRS("FoundLKDVia")="Facebook" Then Response.Write "Selected"%>>Facebook
											<Option <% If objRS("FoundLKDVia")="Linkedin" Then Response.Write "Selected"%>>Linkedin
											<Option <% If objRS("FoundLKDVia")="Twitter" Then Response.Write "Selected"%>>Twitter
											<Option <% If objRS("FoundLKDVia")="MatchingDonor.com" Then Response.Write "Selected"%>>MatchingDonor.com
											<Option <% If objRS("FoundLKDVia")="Family member" Then Response.Write "Selected"%>>Family member
											<Option <% If objRS("FoundLKDVia")="Friend" Then Response.Write "Selected"%>>Friend
											<Option <% If objRS("FoundLKDVia")="Significant other" Then Response.Write "Selected"%>>Significant other
											<Option <% If objRS("FoundLKDVia")="Acquaintance" Then Response.Write "Selected"%>>Acquaintance
											<Option <% If objRS("FoundLKDVia")="Other" Then Response.Write "Selected"%>>Other
											</Select></TD>
						<TD align="center"><Select name="txtMedCenter<%=objRS("CallID")%>" >
											<Option <% If objRS("MedCenter")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("MedCenter")="UWMC" Then Response.Write "Selected"%>>UWMC
											<Option <% If objRS("MedCenter")="SCH" Then Response.Write "Selected"%>>SCH
											</Select></TD>
						<TD align="center"><input type=text name="txtAttempt1<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt1 Date')" maxlength=50 value=<%=objRS("Attempt1")%>></TD>
						<TD align="center"><input type=text name="txtAttempt2<%=objRS("CallID")%>" size=8 onBlur="validate_date(this,'Attempt2 Date')" maxlength=50 value=<%=objRS("Attempt2")%>></TD>
						<TD align="center"><Select name="txtOutcome<%=objRS("CallID")%>" >
											<Option <% If objRS("Outcome")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("Outcome")="No response" Then Response.Write "Selected"%>>No response
											<Option <% If objRS("Outcome")="R/O" Then Response.Write "Selected"%>>R/O
											<Option <% If objRS("Outcome")="Info only" Then Response.Write "Selected"%>>Info only
											<Option <% If objRS("Outcome")="Proceed with interview" Then Response.Write "Selected"%>>Proceed with interview
											</Select></TD>
						<TD align="center"><textarea rows=2 cols=30 name="txtComments<%=objRS("CallID")%>"><%=objRS("Comments")%></textarea></TD>
						<TD align="center">
						<% If Len(objRS("PatientID"))>0 then%>

						<%Else%>
						<%If Request.Form("btnSubmit") = "Save" or Len(Request.Form("Action"))=0 Then %>
						    <input type="submit"  name="Selected<%=objRS("CallID")%>" value="Screening">
						<%end If %>    
						<%End If%>
						                    </TD>

						</TR>
							<%objRS.MoveNext
							Loop
							
							objRS.Close
					Set objRS = Nothing%>

						</table>
                         </form>
    
    <%End If%>
					
                       
<%If Request.Form("btnSubmit") = "Save" or Len(Request.Form("Action"))=0 Then%>
                    <form action="LKDCallLog.asp" method="post" name="frmUpdate" ID="Form2">
				Calls From <input type="text" name="txtStartDate" size=9 onBlur="validate_date(this,'Start Date')" ID="Text7">
				To <input type="text" name="txtEndDate" size=9 onBlur="validate_date(this,'End Date')"  ID="Text8">
					<input type="hidden" name="Action" value="NoUpdate">	
					<input type=submit name="btnSubmit" value="Preview" >
					</form>
					<%
    End If

					oConn.Close
					Set oConn = Nothing
		%>


					</p>

					</td>
			</tr>
		</table>
	</body>

</html>








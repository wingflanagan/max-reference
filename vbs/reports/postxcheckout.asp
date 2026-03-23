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
		if (emptyvalidation(txtTxDate,"The Transplant Date is empty")==false) {txtTxDate.focus(); return false;};
		if (txtRefID.selectedIndex == 0) {alert('The Referrel Date is empty');txtRefID.focus(); return false;};
		}
		}


		function formvalidationdonor(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtOpDate,"The Operation Date is empty")==false) {txtOpDate.focus(); return false;};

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
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objCmd5
					Dim objCmd
					Dim objParm1
					Dim objCmd1
					Dim objParm2
					Dim ObjRS2
					Dim objParm
					Dim ObjRS
					Dim ObjRS1
					Dim ObjRS4
					Dim ObjRS5
					Dim ObjRS3
					Dim objCmd3
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim strSQL3
					Dim strSQL4
					Dim strSQL5
					Dim Counter
					Dim ProviderSection
					Dim UserRS
					Dim UserRS1
					Dim FullAccess
					Dim oRS1
					Dim Attending
					Dim myMail
					Dim myMail2
					Dim Authenticator
					Dim AuthenticatorDate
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

' *******************************************************************************************************
' * Step1: If Other type of patient
' *******************************************************************************************************
		If objRS2("PatientType")="Other" or objRS2("PatientType")="Outside Tx" Then
				Response.Write("<p>No Post Transplant Checkout data for this type of patient</p>")

' *******************************************************************************************************
' * Step2: If Donor type of patient
' *******************************************************************************************************
		ElseIf objRS2("PatientType")="Donor" Then
            
           Response.Write("<p>No Post Transplant Checkout data for donor</p>")


' *******************************************************************************************************
' * Step3: Update Referral status in Workup table of each referral for the patient
' *******************************************************************************************************
	Else
				
				If Request.Form("Action") = "Add Checkout" Then


						adCmdText = 1
						'Start building the SQL string

						
							'Start building the SQL string
							strInsert = "Insert into SurgeonCheckout (TxID, PatientID,CheckoutDate, Program, LastChange, EduUpdates"
							strValues = "Values (" &CStr(Request.Form("txtTxID")) & ","&CStr(Request.QueryString("ID"))&",'" &CStr(Request.Form("txtCheckoutDate")) & "','Liver','"& Cstr(Date) & "', 0 "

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
' *******************************************************************************************************
' * Step4: Display the tx list
' *******************************************************************************************************

					'Verify user access rights

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing%>

                    <p><font color=red>FOR LIVER TRANSPLANT SURGEON ONLY</font></p>
					
					<p>Select a Post-Transplant Checkout Date for corresponding Transplant</p>
							<Table border=1 >
							<th  bgcolor="#dbdbdb" align="center">Checkout Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Translant Date<font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Program</th>
													

					<%If FullAccess then%>
							<TR>

							<form onsubmit="return formvalidation(this)" action="postxcheckout.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmAdd">
							<input type="hidden" name="Action" value="Add Checkout">
							<TD align="center"><input type=text name="txtCheckoutDate" onBlur="validate_date(this,'Checkout Date')" maxlength=10 size=10></TD>
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID, LiverType, KidneyType, PancreasType from Transplants where LiverType is not NULL and  PatientID=" &Request.QueryString("ID")&"  ORDER BY TxDate", Oconn, 1, 3
								%>
							<TD colspan="3" align="center">
							<select name=txtTxID>
							<option></option>
							<%
							'Loop through the recordset adding each referral date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" >
							<%=objRS4("TxDate")&" for "&objRS4("LiverType")%></option>
							<%
							objRS4.MoveNext
							Loop
							%>
							</select>
							</TD>
							<TD colspan="2" align="center">
                                 
									<Input type="submit" name=btnSubmit value="Save">
									
                            </form>
							</TD>
							</TR>
							
							<%'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

						End If
							
							 Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * From max_adm.qSurgeonCheckout Where PatientID="&Request.QueryString("ID")&" order by CheckoutDate desc " , oConn, 1, 3

							Do While not objRS.EOF%>


							<TR>
							<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=vis&page=vbs/reports/LiverSurgeonCheckout.asp&VID=<%=objRS("CKID")%>&ID=<%=objRS("PatientID")%>&MRN=U<%=objRS2("HospitalNum")%>><%=objRS("CheckoutDate")%></a></TD>
							<TD align="center"><%=objRS("TxDate")%> &nbsp; </TD>
							<TD align="center"><%=objRS("Program")%> &nbsp; </TD>
							
							</TR>
							<%objRS.MoveNext
							Loop%>

							</Table>
						<%objRS.Close
					Set objRS = Nothing
										
					
		End If

					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>


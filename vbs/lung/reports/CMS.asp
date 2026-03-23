<%Option Explicit%>
<html>
	<head>
		<title>CMS Reports</title>
	</head>
	<body bgcolor=white style='font:10pt Arial'>
			<hr>
			<b><font size=4>CMS Transplant Survey Requested Lists</font></b>
			<hr>
			<table border=0 cellpadding="2" cellspacing="0" style='font:10pt Arial'>
						<tr><form target="report" action="listCMSWaitingLists.asp" method=post name=frmDisplay ID="Form1">
							<td><b>#1 Current Active Waiting Patients</td>
							<td><input type=hidden name=txtOrgan value=Lung>
							Sort by:<select name=sortBy>
							<option value="ListingDate desc,PatientName">Date
							<option value="PatientName">Name
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listCMSDelisted.asp" method=post name=frmDisplay ID="Form2">
							<td><b>#2 Patients Delisted (Died or Transplanted)</td>
							<td><input type=hidden name=txtOrgan value=Lung>
							Sort by:<select name=sortBy>
							<option value="TxDate desc,DeathDate desc,PatientName">Date
							<option value="PatientName">Name
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit7"></form></td>
						</tr>
						<tr><form target="report" action="listCMSDelistedOther.asp" method=post name=frmDisplay ID="Form3">
							<td><b>#3 Patients Delisted (Other Reasons)</td>
							<td><input type=hidden name=txtOrgan value=Lung>
							Sort by:<select name=sortBy>
							<option value="[Date of removal] desc,PatientName">Date
							<option value="PatientName">Name
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						<tr><form target="report" action="listCMSEvalNotListed.asp" method=post name=frmDisplay ID="Form10">
							<td><b>#4 Evaluated but not Listed Patients</td>
							<td><input type=hidden name=txtOrgan value=Lung>
							Workup:<select name=workup>
							<option></option>
							<option value=full>Full
							<option value=part>Partial
							</select>&nbsp;
							Sort by:<select name=sortBy>
							<option value="DecisionDate desc,PatientName">Date
							<option value="PatientName">Name
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listCMSTransplanted.asp" method=post name=frmDisplay ID="Form4">
							<td><b>#5 Patients Transplanted</td>
							<td><input type=hidden name=txtOrgan value=Lung>
							Sort by:<select name=sortBy>
							<option value="TxDate desc,PatientName">Date
							<option value="PatientName">Name
							</select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
						<tr><form target="report" action="listCMSInpatients.asp" method=post name=frmDisplay ID="Form6">
							<td><b>#7 Current Inpatients</td>
							<td><input type=hidden name=txtOrgan value=Lung></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
						<tr><form target="report" action="../../common/listCMSFollowups.asp" method=post name=frmDisplay ID="Form9">
							<td><b>#8 Follow-up Visits</td>
							<td><input type=hidden name=txtOrgan value=Lung></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
			</table>
	</body>
</html>
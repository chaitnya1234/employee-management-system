package com.User;

import java.io.InputStream;
import java.sql.Blob;
import java.sql.Date;

public class Post {
	private int id;
	private String empid;
	private String empfirst;
	private Date pdate;
	private String empmiddle;
	private String emplast;
	private String dob;
	private String gender;
	private String contact;
	private String address;
	private String designation;
	private String department;
	private String employee_type;
	private String start_date;
	private String end_date;
	private String salary;
	private String ctc;
	//declare a 10mb byte array for the pan card file
	private byte[] pan_card_file = new byte[1024 * 1024 * 10]; // 10 MB
	//declare a 10mb byte array for the aadhar card file
	private byte[] aadhar_card_file = new byte[1024 * 1024 * 10]; // 10 MB
	//declare a 10mb byte array for the experience certificate file
	private byte[] experience_cert_file = new byte[1024 * 1024 * 10]; // 10 MB
	//declare a 10mb byte array for the 10th certificate file
	private byte[] certificate_10_file = new byte[1024 * 1024 * 10]; // 10 MB
	//declare a 10mb byte array for the 12th certificate file
	private byte[] certificate_12_file = new byte[1024 * 1024 * 10]; // 10 MB
	private UserDetails user;

	public Post(int id, String empid, String empfirst, Date pdate, String empmiddle, String emplast, String dob,
			String gender, String contact, String address, String designation, String department, String employee_type,
			String start_date, String end_date, String salary, String ctc, 
			byte[] pan_card_file, byte[] aadhar_card_file, byte[] experience_cert_file, byte[] certificate_10_file, byte[] certificate_12_file,
			UserDetails user) {
		super();
		this.id = id;
		this.empid = empid;
		this.empfirst = empfirst;
		this.pdate = pdate;
		this.empmiddle = empmiddle;
		this.emplast = emplast;
		this.dob = dob;
		this.gender = gender;
		this.contact = contact;
		this.address = address;
		this.designation = designation;
		this.department = department;
		this.employee_type = employee_type;
		this.start_date = start_date;
		this.end_date = end_date;
		this.salary = salary;
		this.ctc = ctc;
		this.user = user;
		this.pan_card_file = pan_card_file;
		this.aadhar_card_file = aadhar_card_file;
		this.experience_cert_file = experience_cert_file;
		this.certificate_10_file = certificate_10_file;
		this.certificate_12_file = certificate_12_file;
	}

	public Post() {
		super();
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getEmpid() {
		return empid;
	}

	public void setEmpid(String empid) {
		this.empid = empid;
	}

	public String getEmpfirst() {
		return empfirst;
	}

	public void setEmpfirst(String empfirst) {
		this.empfirst = empfirst;
	}

	public String getEmpmiddle() {
		return empmiddle;
	}

	public void setEmpmiddle(String empmiddle) {
		this.empmiddle = empmiddle;
	}

	public String getEmplast() {
		return emplast;
	}

	public void setEmplast(String emplast) {
		this.emplast = emplast;
	}

	public String getDob() {
		return dob;
	}

	public void setDob(String dob) {
		this.dob = dob;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getContact() {
		return contact;
	}

	public void setContact(String contact) {
		this.contact = contact;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getDesignation() {
		return designation;
	}

	public void setDesignation(String designation) {
		this.designation = designation;
	}

	public String getDepartment() {
		return department;
	}

	public void setDepartment(String department) {
		this.department = department;
	}

	public String getEmployee_type() {
		return employee_type;
	}

	public void setEmployee_type(String employee_type) {
		this.employee_type = employee_type;
	}

	public String getStart_date() {
		return start_date;
	}

	public void setStart_date(String start_date) {
		this.start_date = start_date;
	}

	public String getEnd_date() {
		return end_date;
	}

	public void setEnd_date(String end_date) {
		this.end_date = end_date;
	}

	public String getSalary() {
		return salary;
	}

	public void setSalary(String salary) {
		this.salary = salary;
	}

	public String getCtc() {
		return ctc;
	}

	public void setCtc(String ctc) {
		this.ctc = ctc;
	}

	public Date getPdate() {
		return pdate;
	}

	public void setPdate(Date pdate) {
		this.pdate = pdate;
	}

	public UserDetails getUser() {
		return user;
	}

	public void setUser(UserDetails user) {
		this.user = user;
	}

	public byte[] getPan_card_file() {
		return pan_card_file;
	}

	public void setPan_card_file(byte[] pan_card_file) {
		this.pan_card_file = pan_card_file;
	}

	public byte[] getAadhar_card_file() {
		return aadhar_card_file;
	}

	public void setAadhar_card_file(byte[] aadhar_card_file) {
		this.aadhar_card_file = aadhar_card_file;
	}

	public byte[] getExperience_cert_file() {
		return experience_cert_file;
	}

	public void setExperience_cert_file(byte[] experience_cert_file) {
		this.experience_cert_file = experience_cert_file;
	}

	public byte[] getCertificate_10_file() {
		return certificate_10_file;
	}

	public void setCertificate_10_file(byte[] certificate_10_file) {
		this.certificate_10_file = certificate_10_file;
	}

	public byte[] getCertificate_12_file() {
		return certificate_12_file;
	}

	public void setCertificate_12_file(byte[] certificate_12_file) {
		this.certificate_12_file = certificate_12_file;
	}



}

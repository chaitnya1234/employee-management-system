package com.DAO;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import java.sql.Blob;
import java.sql.SQLException;

import com.User.Post;

public class PostDAO {
	private Connection conn;

	public PostDAO(Connection conn) {
		super();
		this.conn = conn;
	}

	public boolean AddEmployee(String eid, String ef, String em, String mi, String di, String ge, String co, String ad,
			String de, String dip, String et, String st, String ed, String s, String c, int ui, 
			InputStream pan_card_fileStream, InputStream aadhar_card_fileStream,
			InputStream experience_cert_fileStream, InputStream certificate_10_fileStream,
			InputStream certificate_12_fileStream) {
		boolean f = false;
		try {
			String qu = "insert into post(empid,empfirst,empmiddle,emplast,dob,gender,contact,address,designation,department,employee_type,start_date,end_date,salary,ctc,uid,pan_card,aadhar_card,experience_certificate,10th_certificate,12th_certificate) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
			PreparedStatement ps = conn.prepareStatement(qu);
			ps.setString(1, eid);
			ps.setString(2, ef);
			ps.setString(3, em);
			ps.setString(4, mi);
			ps.setString(5, di);
			ps.setString(6, ge);
			ps.setString(7, co);
			ps.setString(8, ad);
			ps.setString(9, de);
			ps.setString(10, dip);
			ps.setString(11, et);
			ps.setString(12, st);
			ps.setString(13, ed);
			ps.setString(14, s);
			ps.setString(15, c);
			ps.setInt(16, ui);
			ps.setBlob(17, pan_card_fileStream);
			ps.setBlob(18, aadhar_card_fileStream);
			ps.setBlob(19, experience_cert_fileStream);
			ps.setBlob(20, certificate_10_fileStream);
			ps.setBlob(21, certificate_12_fileStream);


		
			// Execute the insert statement
		

			int i = ps.executeUpdate();
			if (i == 1) {
				f = true;
			}


			
		} catch (Exception e) {
			e.printStackTrace();
		}

		return f;
	}

	public List<Post> getDepartments() {
		List<Post> list = new ArrayList<Post>();
		Post po = null;
		try {
			String qu = "select distinct department from post";
			PreparedStatement ps = conn.prepareStatement(qu);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				po = new Post();
				po.setDepartment(rs.getString(1));
				list.add(po);
			}

		} catch (Exception e) {

		}
		return list;
	}

	public List<Post> getData(int id) {
		List<Post> list = new ArrayList<Post>();
		Post po = null;
		try {
			String qu = "select * from post where uid=? order by id DESC";
			PreparedStatement ps = conn.prepareStatement(qu);
			ps.setInt(1, id);

			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				po = new Post();
				po.setId(rs.getInt(1));
				po.setEmpid(rs.getString(2));
				po.setEmpfirst(rs.getString(3));
				po.setPdate(rs.getDate(4));
				po.setEmpmiddle(rs.getString(5));
				po.setEmplast(rs.getString(6));
				po.setDob(rs.getString(7));
				po.setGender(rs.getString(8));
				po.setContact(rs.getString(9));
				po.setAddress(rs.getString(10));
				po.setDesignation(rs.getString(11));
				po.setDepartment(rs.getString(12));
				po.setEmployee_type(rs.getString(13));
				po.setStart_date(rs.getString(14));
				po.setEnd_date(rs.getString(15));
				po.setSalary(rs.getString(16));
				po.setCtc(rs.getString(17));
				list.add(po);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public List<Post> getData(int id, String departmentNameFilter) {
		List<Post> list = new ArrayList<Post>();
		Post po = null;
		ResultSet rs = null;
		try {
			if(departmentNameFilter == "All Departments"){ 
				String qu = "select * from post where uid=? order by id desc";
				PreparedStatement ps = conn.prepareStatement(qu);
				ps.setInt(1, id);
				rs = ps.executeQuery();
			}
			else{
				String qu = "select * from post where uid=? and department=? order by id desc";
				PreparedStatement ps = conn.prepareStatement(qu);
				ps.setInt(1, id);
				ps.setString(2, departmentNameFilter);
				rs = ps.executeQuery();
			}
			while (rs.next()) {
				po = new Post();
				po.setId(rs.getInt(1));
				po.setEmpid(rs.getString(2));
				po.setEmpfirst(rs.getString(3));
				po.setPdate(rs.getDate(4));
				po.setEmpmiddle(rs.getString(5));
				po.setEmplast(rs.getString(6));
				po.setDob(rs.getString(7));
				po.setGender(rs.getString(8));
				po.setContact(rs.getString(9));
				po.setAddress(rs.getString(10));
				po.setDesignation(rs.getString(11));
				po.setDepartment(rs.getString(12));
				po.setEmployee_type(rs.getString(13));
				po.setStart_date(rs.getString(14));
				po.setEnd_date(rs.getString(15));
				po.setSalary(rs.getString(16));
				po.setCtc(rs.getString(17));
				Blob b = rs.getBlob("pan_card");
				Blob b1 = rs.getBlob("aadhar_card");
				Blob b2 = rs.getBlob("experience_certificate");
				Blob b3 = rs.getBlob("10th_certificate");
				Blob b4 = rs.getBlob("12th_certificate");
				byte[] pan_card_file = b.getBytes(1, (int) b.length());
				if (pan_card_file != null) {
					System.out.println("file Size Here: " + pan_card_file.length);
					po.setPan_card_file(pan_card_file);
				} else {
					po.setPan_card_file(null);
				}
				byte[] aadhar_card_file = b1.getBytes(1, (int) b1.length());
				if (aadhar_card_file != null) {
					System.out.println("file Size Here: " + aadhar_card_file.length);
					po.setAadhar_card_file(aadhar_card_file);
				} else {
					po.setAadhar_card_file(null);
				}
				byte[] experience_cert_file = b2.getBytes(1, (int) b2.length());
				if (experience_cert_file != null) {
					System.out.println("file Size Here: " + experience_cert_file.length);
					po.setExperience_cert_file(experience_cert_file);
				} else {
					po.setExperience_cert_file(null);
				}
				byte[] certificate_10_file = b3.getBytes(1, (int) b3.length());
				if (certificate_10_file != null) {
					System.out.println("file Size Here: " + certificate_10_file.length);
					po.setCertificate_10_file(certificate_10_file);
				} else {
					po.setCertificate_10_file(null);
				}
				byte[] certificate_12_file = b4.getBytes(1, (int) b4.length());
				if (certificate_12_file != null) {
					System.out.println("file Size Here: " + certificate_12_file.length);
					po.setCertificate_12_file(certificate_12_file);
				} else {
					po.setCertificate_12_file(null);
				}
				list.add(po);
			}

		} catch (Exception e) {

		}
		return list;
	}

	public Post getDataById(int noteId) {
		Post p = null;
		try {
			String qu = "select * from post where id=?";
			PreparedStatement ps = conn.prepareStatement(qu);
			ps.setInt(1, noteId);
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				p = new Post();
				p.setId(rs.getInt(1));
				p.setEmpid(rs.getString(2));
				p.setEmpfirst(rs.getString(3));
				p.setEmpmiddle(rs.getString(5));
				p.setEmplast(rs.getString(6));
				p.setDob(rs.getString(7));
				p.setGender(rs.getString(8));
				p.setContact(rs.getString(9));
				p.setAddress(rs.getString(10));
				p.setDesignation(rs.getString(11));
				p.setDepartment(rs.getString(12));
				p.setEmployee_type(rs.getString(13));
				p.setStart_date(rs.getString(14));
				p.setEnd_date(rs.getString(15));
				p.setSalary(rs.getString(16));
				p.setCtc(rs.getString(17));
				Blob b = rs.getBlob("pan_card");
				Blob b1 = rs.getBlob("aadhar_card");
				Blob b2 = rs.getBlob("experience_certificate");
				Blob b3 = rs.getBlob("10th_certificate");
				Blob b4 = rs.getBlob("12th_certificate");
				byte[] pan_card_file = b.getBytes(1, (int) b.length());
				if (pan_card_file != null) {
					System.out.println("file Size Here: " + pan_card_file.length);
					p.setPan_card_file(pan_card_file);
				} else {
					p.setPan_card_file(null);
				}
				byte[] aadhar_card_file = b1.getBytes(1, (int) b1.length());
				if (aadhar_card_file != null) {
					System.out.println("file Size Here: " + aadhar_card_file.length);
					p.setAadhar_card_file(aadhar_card_file);
				} else {
					p.setAadhar_card_file(null);
				}
				byte[] experience_cert_file = b2.getBytes(1, (int) b2.length());
				if (experience_cert_file != null) {
					System.out.println("file Size Here: " + experience_cert_file.length);
					p.setExperience_cert_file(experience_cert_file);
				} else {
					p.setExperience_cert_file(null);
				}
				byte[] certificate_10_file = b3.getBytes(1, (int) b3.length());
				if (certificate_10_file != null) {
					System.out.println("file Size Here: " + certificate_10_file.length);
					p.setCertificate_10_file(certificate_10_file);
				} else {
					p.setCertificate_10_file(null);
				}
				byte[] certificate_12_file = b4.getBytes(1, (int) b4.length());
				if (certificate_12_file != null) {
					System.out.println("file Size Here: " + certificate_12_file.length);
					p.setCertificate_12_file(certificate_12_file);
				} else {
					p.setCertificate_12_file(null);
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return p;
	}

	public boolean PostUpdate(int nid, String eid, String ef, String em, String mi, String di, String ge, String co,
			String ad, String de, String dip, String et, String st, String ed, String s, String c) {
		boolean f = false;
		try {
			String qu = "update post set empid=?,empfirst=?,empmiddle=?,emplast=?,dob=?,gender=?,contact=?,address=?,designation=?,department=?,employee_type=?,start_date=?,end_date=?,salary=?,ctc=? where id=?";
			PreparedStatement ps = conn.prepareStatement(qu);
			ps.setString(1, eid);
			ps.setString(2, ef);
			ps.setString(3, em);
			ps.setString(4, mi);
			ps.setString(5, di);
			ps.setString(6, ge);
			ps.setString(7, co);
			ps.setString(8, ad);
			ps.setString(9, de);
			ps.setString(10, dip);
			ps.setString(11, et);
			ps.setString(12, st);
			ps.setString(13, ed);
			ps.setString(14, s);
			ps.setString(15, c);
			ps.setInt(16, nid);
			int i = ps.executeUpdate();
			if (i == 1)

			{
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;

	}

	public boolean DeleteEmployee(int nid) {
		boolean f = false;
		try {
			String qu = "delete from post where id=?";
			PreparedStatement ps = conn.prepareStatement(qu);
			ps.setInt(1, nid);
			int x = ps.executeUpdate();
			if (x == 1) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;

	}
}

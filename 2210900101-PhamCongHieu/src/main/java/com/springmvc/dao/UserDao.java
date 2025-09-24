package com.springmvc.dao;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

import org.springframework.jdbc.core.BeanPropertyRowMapper;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;

import com.springmvc.beans.User;



public class UserDao {
 JdbcTemplate template;

 public void setTemplate(JdbcTemplate template) {
  this.template = template;
 }

 public int save(User p) {
  String sql = "insert into blog_2210900101 (tieude_2210900101, ngaytao_2210900101, noidung_2210900101) values('" + p.getTieude_2210900101() + "','" + p.getNgaytao_2210900101() + "','"
    + p.getNoidung_2210900101() + "')";
  return template.update(sql);
 }

 public int update(User p) {
  String sql = "update blog_2210900101 set tieuDe_2210900101='" + p.getTieude_2210900101() + "', ngayTao='" + p.getNgaytao_2210900101() + "',noiDung='"
    + p.getNoidung_2210900101() + "' where id=" + p.getId_2210900101() + "";
  return template.update(sql);
 }

 public int delete(int id) {
  String sql = "delete from blog_2210900101 where id=" + id + "";
  return template.update(sql);
 }

 public User getEmpById(int id) {
  String sql = "select * from blog_2210900101 where id=?";
  return template.queryForObject(sql, new Object[] { id }, new BeanPropertyRowMapper<User>(User.class));
 }

 public List<User> getEmployees() {
  return template.query("select * from blog_2210900101", new RowMapper<User>() {
   public User mapRow(ResultSet rs, int row) throws SQLException {
    User e = new User();
    e.setId_2210900101(rs.getInt(1));
    e.setTieude_2210900101(rs.getString(2));
    e.setNgaytao_2210900101(rs.getString(3));
    e.setNoidung_2210900101(rs.getString(4));
    return e;
   }
  });
 }

}
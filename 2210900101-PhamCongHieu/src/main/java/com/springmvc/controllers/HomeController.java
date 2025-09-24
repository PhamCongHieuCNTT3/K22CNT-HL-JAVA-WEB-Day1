package com.springmvc.controllers;

import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.springmvc.beans.User;
import com.springmvc.dao.UserDao;



@Controller  
public class HomeController {  
 
    @Autowired  
    UserDao dao;//will inject dao from xml file  
      
    /*It displays a form to input data, here "command" is a reserved request attribute 
     *which is used to display object data into form 
     */  
    @GetMapping("/saveform")  
    public String showform(Model m){  
     m.addAttribute("command", new User());
     return "saveform"; 
    }  
    /*It saves object into database. The @ModelAttribute puts request data 
     *  into model object. You need to mention RequestMethod.POST method  
     *  because default request is GET*/  
    @PostMapping(value="/save")  
    public String save(@ModelAttribute("blog_2210900101") User blog_2210900101){  
        dao.save(blog_2210900101);  
        return "redirect:/viewform";//will redirect to viewemp request mapping  
    }  
    /* It provides list of employees in model object */  
    @RequestMapping("/viewform")  
    public String viewemp(Model m){  
        List<User> list=dao.getEmployees();  
        m.addAttribute("list",list);
        return "viewform";  
    }  
    /* It displays object data into form for the given id.  
     * The @PathVariable puts URL data into variable.*/  
    @RequestMapping(value="/editblog_2210900101/{id}")  
    public String edit(@PathVariable int id, Model m){  
     User blog_2210900101=dao.getEmpById(id);  
        m.addAttribute("command",blog_2210900101);
        return "editform";  
    }  
    /* It updates model object. */  
    @RequestMapping(value="/editsave",method = RequestMethod.POST)  
    public String editsave(@ModelAttribute("blog_2210900101") User blog_2210900101){  
        dao.update(blog_2210900101);  
        return "redirect:/viewform";  
    }  
    /* It deletes record for the given id in URL and redirects to /viewform */  
    @RequestMapping(value="/deleteemp/{id}",method = RequestMethod.GET)  
    public String delete(@PathVariable int id){  
        dao.delete(id);  
        return "redirect:/viewform";  
    }
    
}
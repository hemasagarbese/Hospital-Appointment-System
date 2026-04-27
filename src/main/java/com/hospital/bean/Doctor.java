package com.hospital.bean;

public class Doctor extends User {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private String specialty;
    
    public Doctor() {
        setRole("doctor");
    }
    
    public Doctor(int id, String name, String email, String specialty) {
        super(id, name, email, "doctor");
        this.specialty = specialty;
    }
    
    public String getSpecialty() { return specialty; }
    public void setSpecialty(String specialty) { this.specialty = specialty; }
}
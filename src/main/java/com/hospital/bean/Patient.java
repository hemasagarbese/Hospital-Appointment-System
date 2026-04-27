package com.hospital.bean;

public class Patient extends User {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	public Patient() {
        setRole("patient");
    }
    
    public Patient(int id, String name, String email) {
        super(id, name, email, "patient");
    }
}